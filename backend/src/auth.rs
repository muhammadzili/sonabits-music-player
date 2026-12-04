use argon2::{
    password_hash::{rand_core::OsRng as ArgonOsRng, PasswordHash, PasswordHasher, PasswordVerifier, SaltString},
    Argon2,
};
use axum::{
    extract::FromRequestParts,
    http::{header, request::Parts},
};
use base64::{engine::general_purpose::URL_SAFE_NO_PAD, Engine};
use chrono::Utc;
use jsonwebtoken::{decode, encode, Algorithm, DecodingKey, EncodingKey, Header, Validation};
use rand::RngCore;
use serde::{Deserialize, Serialize};
use sha2::{Digest, Sha256};
use uuid::Uuid;

use crate::{
    config::Config,
    error::ApiError,
    security::{constant_time_eq, API_AUDIENCE, ISSUER},
    state::SharedState,
};

// ---------------------------------------------------------------------------
// Passwords (Argon2id)
// ---------------------------------------------------------------------------

pub fn hash_password(password: &str) -> Result<String, ApiError> {
    let salt = SaltString::generate(&mut ArgonOsRng);
    Argon2::default()
        .hash_password(password.as_bytes(), &salt)
        .map(|h| h.to_string())
        .map_err(|e| ApiError::internal(format!("argon2: {e}")))
}

pub fn verify_password(hash: &str, password: &str) -> bool {
    match PasswordHash::new(hash) {
        Ok(parsed) => Argon2::default()
            .verify_password(password.as_bytes(), &parsed)
            .is_ok(),
        Err(_) => false,
    }
}

/// Burn roughly the same CPU as a real verify so login timing does not leak
/// whether an email exists.
pub fn dummy_verify() {
    static DUMMY: &str = "$argon2id$v=19$m=19456,t=2,p=1$c29tZXNhbHRzb21lc2FsdA$3f9k0oC7C9mG0LC9f0eQ0o8Yq0j2x0Yw1Pb0mQeQ0e0";
    let _ = verify_password(DUMMY, "not-a-real-password");
}

// ---------------------------------------------------------------------------
// Access tokens (JWT HS256, short lived)
// ---------------------------------------------------------------------------

#[derive(Debug, Serialize, Deserialize)]
pub struct AccessClaims {
    pub sub: Uuid,
    pub sid: Uuid,
    pub ver: i32,
    pub typ: String,
    pub aud: String,
    pub iss: String,
    pub iat: i64,
    pub exp: i64,
    pub jti: String,
}

pub fn issue_access_token(
    cfg: &Config,
    user_id: Uuid,
    session_id: Uuid,
    token_version: i32,
) -> Result<String, ApiError> {
    let now = Utc::now().timestamp();
    let claims = AccessClaims {
        sub: user_id,
        sid: session_id,
        ver: token_version,
        typ: "access".to_string(),
        aud: API_AUDIENCE.to_string(),
        iss: ISSUER.to_string(),
        iat: now,
        exp: now + cfg.access_ttl_secs,
        jti: Uuid::new_v4().to_string(),
    };
    encode(
        &Header::new(Algorithm::HS256),
        &claims,
        &EncodingKey::from_secret(cfg.jwt_secret.as_bytes()),
    )
    .map_err(|e| ApiError::internal(format!("jwt: {e}")))
}

pub fn decode_access_token(cfg: &Config, token: &str) -> Result<AccessClaims, ApiError> {
    let mut validation = Validation::new(Algorithm::HS256);
    validation.set_audience(&[API_AUDIENCE]);
    validation.set_issuer(&[ISSUER]);
    validation.validate_exp = true;
    decode::<AccessClaims>(
        token,
        &DecodingKey::from_secret(cfg.jwt_secret.as_bytes()),
        &validation,
    )
    .map(|d| d.claims)
    .map_err(|_| ApiError::Unauthorized("Token tidak valid atau kedaluwarsa.".into()))
}

// ---------------------------------------------------------------------------
// Refresh tokens (opaque, SHA-256 hashed at rest)
// ---------------------------------------------------------------------------

pub fn new_refresh_token() -> String {
    let mut buf = [0u8; 32];
    rand::rngs::OsRng.fill_bytes(&mut buf);
    URL_SAFE_NO_PAD.encode(buf)
}

pub fn hash_refresh_token(raw: &str) -> Vec<u8> {
    let mut hasher = Sha256::new();
    hasher.update(raw.as_bytes());
    hasher.finalize().to_vec()
}

// ---------------------------------------------------------------------------
// Extractors
// ---------------------------------------------------------------------------

pub fn bearer_token(headers: &axum::http::HeaderMap) -> Option<String> {
    let value = headers.get(header::AUTHORIZATION)?.to_str().ok()?;
    let (scheme, token) = value.split_once(' ')?;
    if scheme.eq_ignore_ascii_case("bearer") {
        Some(token.trim().to_string())
    } else {
        None
    }
}

#[derive(Clone, Debug)]
pub struct AuthUser {
    pub user_id: Uuid,
}

impl FromRequestParts<SharedState> for AuthUser {
    type Rejection = ApiError;

    async fn from_request_parts(parts: &mut Parts, state: &SharedState) -> Result<Self, Self::Rejection> {
        let token = bearer_token(&parts.headers)
            .ok_or_else(|| ApiError::Unauthorized("Token tidak ditemukan.".into()))?;
        let claims = decode_access_token(&state.cfg, &token)?;
        if claims.typ != "access" {
            return Err(ApiError::Unauthorized("Token tidak valid.".into()));
        }

        // Single source of truth: user must still exist, be active, token version
        // must match, and the session (refresh token id) must not be revoked.
        let row: Option<(bool, i32)> = sqlx::query_as(
            "select u.is_active, u.token_version
             from sb_users u
             join sb_refresh_tokens r on r.id = $2 and r.user_id = u.id
             where u.id = $1 and r.revoked_at is null and r.expires_at > now()",
        )
        .bind(claims.sub)
        .bind(claims.sid)
        .fetch_optional(&state.db)
        .await?;

        match row {
            Some((true, ver)) if ver == claims.ver => Ok(AuthUser {
                user_id: claims.sub,
            }),
            _ => Err(ApiError::Unauthorized(
                "Sesi tidak valid. Silakan login ulang.".into(),
            )),
        }
    }
}

/// Admin guard for the uploader endpoints. Usable from any request part.
#[derive(Clone, Debug)]
pub struct AdminAuth;

impl FromRequestParts<SharedState> for AdminAuth {
    type Rejection = ApiError;

    async fn from_request_parts(parts: &mut Parts, state: &SharedState) -> Result<Self, Self::Rejection> {
        let provided = parts
            .headers
            .get("x-admin-token")
            .and_then(|v| v.to_str().ok())
            .map(|s| s.to_string())
            .or_else(|| bearer_token(&parts.headers));

        let provided = provided.ok_or_else(|| ApiError::Unauthorized("Admin token diperlukan.".into()))?;
        if constant_time_eq(provided.as_bytes(), state.cfg.admin_token.as_bytes()) {
            Ok(AdminAuth)
        } else {
            Err(ApiError::Unauthorized("Admin token salah.".into()))
        }
    }
}
