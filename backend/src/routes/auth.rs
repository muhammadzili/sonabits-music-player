use std::{
    net::SocketAddr,
    time::Duration as StdDuration,
};

use axum::{
    extract::{ConnectInfo, State},
    http::HeaderMap,
    Json,
};
use chrono::{DateTime, Duration, Utc};
use serde::{Deserialize, Serialize};
use serde_json::{json, Value};
use uuid::Uuid;

use crate::{
    auth::{
        dummy_verify, hash_password, hash_refresh_token, issue_access_token, new_refresh_token,
        verify_password, AuthUser,
    },
    error::ApiError,
    models::{user_json, RefreshRow, UserRow},
    security::client_ip,
    state::SharedState,
};

#[derive(Serialize)]
pub struct TokenPair {
    pub access_token: String,
    pub refresh_token: String,
    pub token_type: &'static str,
    pub expires_in: i64,
    pub user: Value,
}

#[derive(Deserialize)]
pub struct RegisterReq {
    pub email: String,
    pub password: String,
    pub username: String,
}

#[derive(Deserialize)]
pub struct LoginReq {
    pub email: String,
    pub password: String,
}

#[derive(Deserialize)]
pub struct RefreshReq {
    pub refresh_token: String,
}

#[derive(Deserialize)]
pub struct UpdateMeReq {
    pub username: Option<String>,
}

#[derive(Deserialize)]
pub struct ChangePasswordReq {
    pub current_password: String,
    pub new_password: String,
}

// ---------------------------------------------------------------------------
// Validation helpers
// ---------------------------------------------------------------------------

pub fn normalize_email(raw: &str) -> Result<String, ApiError> {
    let email = raw.trim().to_lowercase();
    if email.len() < 6 || email.len() > 254 || email.contains(char::is_whitespace) {
        return Err(ApiError::BadRequest("Email tidak valid.".into()));
    }
    let (local, domain) = email
        .split_once('@')
        .ok_or_else(|| ApiError::BadRequest("Email tidak valid.".into()))?;
    if local.is_empty()
        || local.len() > 64
        || !domain.contains('.')
        || domain.starts_with('.')
        || domain.ends_with('.')
    {
        return Err(ApiError::BadRequest("Email tidak valid.".into()));
    }
    if !email
        .chars()
        .all(|c| c.is_ascii_alphanumeric() || "@._+-".contains(c))
    {
        return Err(ApiError::BadRequest("Email tidak valid.".into()));
    }
    Ok(email)
}

pub fn normalize_username(raw: &str) -> Result<String, ApiError> {
    let username = raw.trim();
    let len = username.chars().count();
    if !(3..=24).contains(&len)
        || !username
            .chars()
            .all(|c| c.is_ascii_alphanumeric() || c == '_')
    {
        return Err(ApiError::BadRequest(
            "Username 3-24 karakter, hanya huruf, angka, dan underscore.".into(),
        ));
    }
    Ok(username.to_string())
}

pub fn validate_password(password: &str) -> Result<(), ApiError> {
    if password.len() < 8 || password.len() > 128 {
        return Err(ApiError::BadRequest("Password minimal 8 karakter.".into()));
    }
    let has_letter = password.chars().any(|c| c.is_alphabetic());
    let has_digit = password.chars().any(|c| c.is_numeric());
    if !has_letter || !has_digit {
        return Err(ApiError::BadRequest(
            "Password harus mengandung huruf dan angka.".into(),
        ));
    }
    Ok(())
}

fn user_agent(headers: &HeaderMap) -> Option<String> {
    headers
        .get(axum::http::header::USER_AGENT)
        .and_then(|v| v.to_str().ok())
        .map(|s| s.chars().take(220).collect())
}

// ---------------------------------------------------------------------------
// Session helpers
// ---------------------------------------------------------------------------

async fn create_session(
    st: &SharedState,
    user_id: Uuid,
    family: Uuid,
    expires_at: chrono::DateTime<Utc>,
    ip: &str,
    ua: Option<&str>,
) -> Result<(Uuid, String), ApiError> {
    let raw = new_refresh_token();
    let hash = hash_refresh_token(&raw);
    let id: Uuid = sqlx::query_scalar(
        "insert into sb_refresh_tokens (user_id, family, token_hash, user_agent, ip, expires_at)
         values ($1, $2, $3, $4, $5::inet, $6)
         returning id",
    )
    .bind(user_id)
    .bind(family)
    .bind(hash)
    .bind(ua)
    .bind(ip)
    .bind(expires_at)
    .fetch_one(&st.db)
    .await?;
    Ok((id, raw))
}

async fn audit(
    st: &SharedState,
    user_id: Option<Uuid>,
    action: &str,
    ip: &str,
    ua: Option<&str>,
    meta: Value,
) {
    let res = sqlx::query(
        "insert into sb_audit_log (user_id, action, ip, user_agent, meta)
         values ($1, $2, $3::inet, $4, $5)",
    )
    .bind(user_id)
    .bind(action)
    .bind(ip)
    .bind(ua)
    .bind(meta)
    .execute(&st.db)
    .await;
    if let Err(e) = res {
        tracing::warn!(error = %e, "failed to write audit log");
    }
}

fn guard(st: &SharedState, key: &str, limit: f64, window: u64) -> Result<(), ApiError> {
    if st.limiter.check(key, limit, StdDuration::from_secs(window)) {
        Ok(())
    } else {
        Err(ApiError::TooMany(
            "Terlalu banyak percobaan. Coba lagi nanti.".into(),
        ))
    }
}

// ---------------------------------------------------------------------------
// Handlers
// ---------------------------------------------------------------------------

pub async fn register(
    State(st): State<SharedState>,
    ConnectInfo(addr): ConnectInfo<SocketAddr>,
    headers: HeaderMap,
    Json(req): Json<RegisterReq>,
) -> Result<Json<TokenPair>, ApiError> {
    let ip = client_ip(&headers, Some(addr.ip())).to_string();
    let ua = user_agent(&headers);
    guard(&st, &format!("register:{ip}"), 10.0, 600)?;

    let email = normalize_email(&req.email)?;
    let username = normalize_username(&req.username)?;
    validate_password(&req.password)?;

    let existing: Option<Uuid> =
        sqlx::query_scalar("select id from sb_users where email = $1 or lower(username) = lower($2)")
            .bind(&email)
            .bind(&username)
            .fetch_optional(&st.db)
            .await?;
    if existing.is_some() {
        // Same message for both fields: no account enumeration.
        return Err(ApiError::Conflict(
            "Email atau username sudah terdaftar.".into(),
        ));
    }

    let password_hash = hash_password(&req.password)?;

    let user: UserRow = sqlx::query_as(
        "insert into sb_users (email, username, password_hash)
         values ($1, $2, $3)
         returning id, email, username, token_version, created_at",
    )
    .bind(&email)
    .bind(&username)
    .bind(&password_hash)
    .fetch_one(&st.db)
    .await
    .map_err(|e| match &e {
        sqlx::Error::Database(db) if db.code().as_deref() == Some("23505") => {
            ApiError::Conflict("Email atau username sudah terdaftar.".into())
        }
        _ => ApiError::from(e),
    })?;

    let expires = Utc::now() + Duration::seconds(st.cfg.refresh_ttl_secs);
    let session_id = create_session(
        &st,
        user.id,
        Uuid::new_v4(),
        expires,
        &ip,
        ua.as_deref(),
    )
    .await?;

    let access = issue_access_token(&st.cfg, user.id, session_id.0, user.token_version)?;
    audit(&st, Some(user.id), "register", &ip, ua.as_deref(), json!({})).await;

    Ok(Json(TokenPair {
        access_token: access,
        refresh_token: session_id.1,
        token_type: "Bearer",
        expires_in: st.cfg.access_ttl_secs,
        user: user_json(&user),
    }))
}

pub async fn login(
    State(st): State<SharedState>,
    ConnectInfo(addr): ConnectInfo<SocketAddr>,
    headers: HeaderMap,
    Json(req): Json<LoginReq>,
) -> Result<Json<TokenPair>, ApiError> {
    let ip = client_ip(&headers, Some(addr.ip())).to_string();
    let ua = user_agent(&headers);
    guard(&st, &format!("login:{ip}"), 20.0, 600)?;

    let email = normalize_email(&req.email).unwrap_or_else(|_| req.email.trim().to_lowercase());

    let fails: i64 = sqlx::query_scalar(
        "select count(*) from sb_login_attempts
         where ok = false
           and created_at > now() - make_interval(secs => $3)
           and (email = $1 or ip = $2::inet)",
    )
    .bind(&email)
    .bind(&ip)
    .bind(st.cfg.login_window_secs as f64)
    .fetch_one(&st.db)
    .await?;

    if fails >= st.cfg.login_max_fails {
        audit(&st, None, "login_locked", &ip, ua.as_deref(), json!({ "email": email })).await;
        return Err(ApiError::TooMany(
            "Akun terkunci sementara karena percobaan gagal. Coba lagi beberapa menit.".into(),
        ));
    }

    let found: Option<(Uuid, String, String, i32, DateTime<Utc>, String)> = sqlx::query_as(
        "select id, email, username, token_version, created_at, password_hash
         from sb_users where email = $1",
    )
    .bind(&email)
    .fetch_optional(&st.db)
    .await?;

    let invalid = || ApiError::Unauthorized("Email atau password salah.".into());

    let Some((user_id, user_email, username, token_version, created_at, password_hash)) = found
    else {
        dummy_verify();
        let _ = sqlx::query(
            "insert into sb_login_attempts (email, ip, ok) values ($1, $2::inet, false)",
        )
        .bind(&email)
        .bind(&ip)
        .execute(&st.db)
        .await;
        return Err(invalid());
    };

    let user = UserRow {
        id: user_id,
        email: user_email,
        username,
        token_version,
        created_at,
    };

    if !verify_password(&password_hash, &req.password) {
        let _ = sqlx::query(
            "insert into sb_login_attempts (email, ip, ok) values ($1, $2::inet, false)",
        )
        .bind(&email)
        .bind(&ip)
        .execute(&st.db)
        .await;
        audit(&st, Some(user.id), "login_failed", &ip, ua.as_deref(), json!({})).await;
        return Err(invalid());
    }

    let is_active: bool = sqlx::query_scalar("select is_active from sb_users where id = $1")
        .bind(user.id)
        .fetch_one(&st.db)
        .await?;
    if !is_active {
        return Err(ApiError::Forbidden("Akun dinonaktifkan.".into()));
    }

    let _ = sqlx::query("insert into sb_login_attempts (email, ip, ok) values ($1, $2::inet, true)")
        .bind(&email)
        .bind(&ip)
        .execute(&st.db)
        .await;

    sqlx::query("update sb_users set last_login_at = now() where id = $1")
        .bind(user.id)
        .execute(&st.db)
        .await?;

    let expires = Utc::now() + Duration::seconds(st.cfg.refresh_ttl_secs);
    let session = create_session(&st, user.id, Uuid::new_v4(), expires, &ip, ua.as_deref()).await?;
    let access = issue_access_token(&st.cfg, user.id, session.0, user.token_version)?;

    audit(&st, Some(user.id), "login", &ip, ua.as_deref(), json!({})).await;

    Ok(Json(TokenPair {
        access_token: access,
        refresh_token: session.1,
        token_type: "Bearer",
        expires_in: st.cfg.access_ttl_secs,
        user: user_json(&user),
    }))
}

pub async fn refresh(
    State(st): State<SharedState>,
    ConnectInfo(addr): ConnectInfo<SocketAddr>,
    headers: HeaderMap,
    Json(req): Json<RefreshReq>,
) -> Result<Json<TokenPair>, ApiError> {
    let ip = client_ip(&headers, Some(addr.ip())).to_string();
    let ua = user_agent(&headers);
    guard(&st, &format!("refresh:{ip}"), 120.0, 600)?;

    let hash = hash_refresh_token(req.refresh_token.trim());

    let mut tx = st.db.begin().await?;
    let row: Option<RefreshRow> = sqlx::query_as(
        "select id, user_id, family, expires_at, revoked_at
         from sb_refresh_tokens where token_hash = $1 for update",
    )
    .bind(&hash)
    .fetch_optional(&mut *tx)
    .await?;

    let Some(row) = row else {
        return Err(ApiError::Unauthorized("Sesi tidak dikenal.".into()));
    };

    // Reuse of an already-rotated token => treat the whole family as stolen.
    if row.revoked_at.is_some() {
        sqlx::query(
            "update sb_refresh_tokens set revoked_at = now()
             where family = $1 and revoked_at is null",
        )
        .bind(row.family)
        .execute(&mut *tx)
        .await?;
        tx.commit().await?;
        tracing::warn!(user_id = %row.user_id, family = %row.family, "refresh token reuse detected");
        return Err(ApiError::Unauthorized(
            "Sesi tidak valid lagi. Silakan login ulang.".into(),
        ));
    }

    if row.expires_at <= Utc::now() {
        return Err(ApiError::Unauthorized("Sesi kedaluwarsa.".into()));
    }

    let user: Option<(bool, i32, String, String)> = sqlx::query_as(
        "select is_active, token_version, email, username from sb_users where id = $1",
    )
    .bind(row.user_id)
    .fetch_optional(&mut *tx)
    .await?;

    let Some((is_active, token_version, email, username)) = user else {
        return Err(ApiError::Unauthorized("Akun tidak ditemukan.".into()));
    };
    if !is_active {
        return Err(ApiError::Forbidden("Akun dinonaktifkan.".into()));
    }

    // Rotate: new token in the same family, old one revoked immediately.
    let new_id = Uuid::new_v4();
    let raw = new_refresh_token();
    sqlx::query(
        "insert into sb_refresh_tokens (id, user_id, family, token_hash, user_agent, ip, expires_at)
         values ($1, $2, $3, $4, $5, $6::inet, $7)",
    )
    .bind(new_id)
    .bind(row.user_id)
    .bind(row.family)
    .bind(hash_refresh_token(&raw))
    .bind(ua.as_deref())
    .bind(&ip)
    .bind(row.expires_at)
    .execute(&mut *tx)
    .await?;

    sqlx::query("update sb_refresh_tokens set revoked_at = now(), replaced_by = $2 where id = $1")
        .bind(row.id)
        .bind(new_id)
        .execute(&mut *tx)
        .await?;

    tx.commit().await?;

    let access = issue_access_token(&st.cfg, row.user_id, new_id, token_version)?;

    Ok(Json(TokenPair {
        access_token: access,
        refresh_token: raw,
        token_type: "Bearer",
        expires_in: st.cfg.access_ttl_secs,
        user: json!({ "id": row.user_id, "email": email, "username": username }),
    }))
}

pub async fn logout(
    State(st): State<SharedState>,
    ConnectInfo(addr): ConnectInfo<SocketAddr>,
    headers: HeaderMap,
    Json(req): Json<RefreshReq>,
) -> Result<Json<Value>, ApiError> {
    let ip = client_ip(&headers, Some(addr.ip())).to_string();
    let hash = hash_refresh_token(req.refresh_token.trim());
    let affected = sqlx::query(
        "update sb_refresh_tokens set revoked_at = now()
         where token_hash = $1 and revoked_at is null",
    )
    .bind(&hash)
    .execute(&st.db)
    .await?
    .rows_affected();

    audit(&st, None, "logout", &ip, user_agent(&headers).as_deref(), json!({ "revoked": affected })).await;
    Ok(Json(json!({ "ok": true })))
}

pub async fn me(State(st): State<SharedState>, user: AuthUser) -> Result<Json<Value>, ApiError> {
    let row: UserRow = sqlx::query_as(
        "select id, email, username, token_version, created_at from sb_users where id = $1",
    )
    .bind(user.user_id)
    .fetch_one(&st.db)
    .await?;
    Ok(Json(json!({ "user": user_json(&row) })))
}

pub async fn update_me(
    State(st): State<SharedState>,
    user: AuthUser,
    Json(req): Json<UpdateMeReq>,
) -> Result<Json<Value>, ApiError> {
    if let Some(raw) = req.username {
        let username = normalize_username(&raw)?;
        let taken: Option<Uuid> = sqlx::query_scalar(
            "select id from sb_users where lower(username) = lower($1) and id <> $2",
        )
        .bind(&username)
        .bind(user.user_id)
        .fetch_optional(&st.db)
        .await?;
        if taken.is_some() {
            return Err(ApiError::Conflict("Username sudah dipakai.".into()));
        }
        sqlx::query("update sb_users set username = $2 where id = $1")
            .bind(user.user_id)
            .bind(&username)
            .execute(&st.db)
            .await?;
    }

    let row: UserRow = sqlx::query_as(
        "select id, email, username, token_version, created_at from sb_users where id = $1",
    )
    .bind(user.user_id)
    .fetch_one(&st.db)
    .await?;
    Ok(Json(json!({ "user": user_json(&row) })))
}

pub async fn change_password(
    State(st): State<SharedState>,
    ConnectInfo(addr): ConnectInfo<SocketAddr>,
    headers: HeaderMap,
    user: AuthUser,
    Json(req): Json<ChangePasswordReq>,
) -> Result<Json<Value>, ApiError> {
    let ip = client_ip(&headers, Some(addr.ip())).to_string();
    validate_password(&req.new_password)?;

    let current_hash: String = sqlx::query_scalar("select password_hash from sb_users where id = $1")
        .bind(user.user_id)
        .fetch_one(&st.db)
        .await?;

    if !verify_password(&current_hash, &req.current_password) {
        return Err(ApiError::Unauthorized("Password lama salah.".into()));
    }

    let new_hash = hash_password(&req.new_password)?;

    let mut tx = st.db.begin().await?;
    sqlx::query("update sb_users set password_hash = $2, token_version = token_version + 1 where id = $1")
        .bind(user.user_id)
        .bind(&new_hash)
        .execute(&mut *tx)
        .await?;
    // Every other session of this user dies immediately.
    sqlx::query("update sb_refresh_tokens set revoked_at = now() where user_id = $1 and revoked_at is null")
        .bind(user.user_id)
        .execute(&mut *tx)
        .await?;
    tx.commit().await?;

    audit(&st, Some(user.user_id), "password_changed", &ip, user_agent(&headers).as_deref(), json!({})).await;

    Ok(Json(json!({ "ok": true, "reauth_required": true })))
}
