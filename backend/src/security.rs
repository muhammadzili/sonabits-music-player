use std::net::IpAddr;

use axum::{
    extract::{Request, State},
    http::{header, HeaderMap, HeaderValue},
    middleware::Next,
    response::Response,
};
use chrono::Utc;
use jsonwebtoken::{decode, encode, Algorithm, DecodingKey, EncodingKey, Header, Validation};
use serde::{Deserialize, Serialize};
use uuid::Uuid;

use crate::{config::Config, error::ApiError, state::SharedState};

pub const MEDIA_AUDIENCE: &str = "sonabits-media";
pub const API_AUDIENCE: &str = "sonabits-api";
pub const ISSUER: &str = "sonabits";

#[derive(Debug, Serialize, Deserialize)]
pub struct MediaClaims {
    pub sub: String,
    pub kind: String,
    pub aud: String,
    pub iss: String,
    pub iat: i64,
    pub exp: i64,
    pub jti: String,
}

pub fn sign_media_token(cfg: &Config, kind: &str, subject: &str, ttl_secs: i64) -> String {
    let now = Utc::now().timestamp();
    let claims = MediaClaims {
        sub: subject.to_string(),
        kind: kind.to_string(),
        aud: MEDIA_AUDIENCE.to_string(),
        iss: ISSUER.to_string(),
        iat: now,
        exp: now + ttl_secs,
        jti: Uuid::new_v4().to_string(),
    };
    encode(
        &Header::new(Algorithm::HS256),
        &claims,
        &EncodingKey::from_secret(cfg.jwt_secret.as_bytes()),
    )
    .unwrap_or_default()
}

pub fn verify_media_token(cfg: &Config, token: &str, expected_kind: &str) -> Result<MediaClaims, ApiError> {
    let mut validation = Validation::new(Algorithm::HS256);
    validation.set_audience(&[MEDIA_AUDIENCE]);
    validation.set_issuer(&[ISSUER]);
    validation.validate_exp = true;

    let data = decode::<MediaClaims>(
        token,
        &DecodingKey::from_secret(cfg.jwt_secret.as_bytes()),
        &validation,
    )
    .map_err(|_| ApiError::Unauthorized("Tautan media tidak valid atau kedaluwarsa.".into()))?;

    if data.claims.kind != expected_kind {
        return Err(ApiError::Unauthorized("Tautan media tidak cocok.".into()));
    }
    Ok(data.claims)
}

pub fn media_url(cfg: &Config, kind: &str, subject: &str) -> String {
    let token = sign_media_token(cfg, kind, subject, cfg.media_ttl_secs);
    format!(
        "{}/api/v1/media/{}/{}?t={}",
        cfg.public_base_url, kind, subject, token
    )
}

/// Real client IP behind cloudflared. The API only listens on loopback, so
/// `CF-Connecting-IP` (set by Cloudflare) can be trusted; fall back to the
/// socket peer address for local requests.
pub fn client_ip(headers: &HeaderMap, peer: Option<IpAddr>) -> IpAddr {
    if let Some(v) = headers.get("cf-connecting-ip").and_then(|v| v.to_str().ok()) {
        if let Ok(ip) = v.trim().parse::<IpAddr>() {
            return ip;
        }
    }
    if let Some(v) = headers.get("x-real-ip").and_then(|v| v.to_str().ok()) {
        if let Ok(ip) = v.trim().parse::<IpAddr>() {
            return ip;
        }
    }
    peer.unwrap_or(IpAddr::from([0, 0, 0, 0]))
}

pub fn constant_time_eq(a: &[u8], b: &[u8]) -> bool {
    if a.len() != b.len() {
        return false;
    }
    let mut diff = 0u8;
    for (x, y) in a.iter().zip(b.iter()) {
        diff |= x ^ y;
    }
    diff == 0
}

pub async fn security_headers(State(_st): State<SharedState>, req: Request, next: Next) -> Response {
    let path = req.uri().path().to_string();
    let mut res = next.run(req).await;
    let headers = res.headers_mut();

    // Konten dinamis (HTML/API) jangan di-cache Cloudflare.
    // Media punya Cache-Control sendiri dari handler.
    if !path.starts_with("/api/v1/media/") {
        headers.insert(
            header::CACHE_CONTROL,
            HeaderValue::from_static("no-store, max-age=0"),
        );
    }
    let set = |headers: &mut HeaderMap, name: header::HeaderName, value: &'static str| {
        headers.insert(name, HeaderValue::from_static(value));
    };
    set(headers, header::X_CONTENT_TYPE_OPTIONS, "nosniff");
    set(headers, header::X_FRAME_OPTIONS, "DENY");
    set(headers, header::REFERRER_POLICY, "no-referrer");
    set(headers, header::STRICT_TRANSPORT_SECURITY, "max-age=31536000; includeSubDomains");
    headers.insert(
        header::HeaderName::from_static("cross-origin-opener-policy"),
        HeaderValue::from_static("same-origin"),
    );
    headers.insert(
        header::HeaderName::from_static("cross-origin-resource-policy"),
        HeaderValue::from_static("same-site"),
    );
    headers.insert(
        header::HeaderName::from_static("permissions-policy"),
        HeaderValue::from_static("geolocation=(), microphone=(), camera=(), payment=()"),
    );
    headers.insert(
        header::HeaderName::from_static("x-robots-tag"),
        HeaderValue::from_static("noindex, nofollow"),
    );
    res
}
