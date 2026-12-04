use std::{env, path::PathBuf};

#[derive(Clone, Debug)]
pub struct Config {
    pub database_url: String,
    pub jwt_secret: String,
    pub admin_token: String,
    pub bind_addr: String,
    pub public_base_url: String,
    pub media_dir: PathBuf,
    pub releases_dir: PathBuf,
    pub cors_origins: Vec<String>,
    pub access_ttl_secs: i64,
    pub refresh_ttl_secs: i64,
    pub media_ttl_secs: i64,
    pub max_json_body: usize,
    pub max_upload_body: usize,
    pub login_max_fails: i64,
    pub login_window_secs: i64,
    pub ffmpeg_bin: String,
    pub ffprobe_bin: String,
}

fn opt(key: &str, default: &str) -> String {
    env::var(key).unwrap_or_else(|_| default.to_string())
}

fn req(key: &str) -> Result<String, String> {
    env::var(key).map_err(|_| format!("environment variable {key} is required"))
}

fn parse_i64(key: &str, default: i64) -> i64 {
    env::var(key).ok().and_then(|v| v.parse().ok()).unwrap_or(default)
}

fn parse_usize(key: &str, default: usize) -> usize {
    env::var(key).ok().and_then(|v| v.parse().ok()).unwrap_or(default)
}

impl Config {
    pub fn from_env() -> Result<Self, String> {
        let database_url = req("DATABASE_URL")?;
        let jwt_secret = req("JWT_SECRET")?;
        if jwt_secret.len() < 32 {
            return Err("JWT_SECRET must be at least 32 characters".into());
        }
        let admin_token = req("ADMIN_TOKEN")?;
        if admin_token.len() < 24 {
            return Err("ADMIN_TOKEN must be at least 24 characters".into());
        }

        let cors_origins = opt("CORS_ORIGINS", "")
            .split(',')
            .map(|s| s.trim().to_string())
            .filter(|s| !s.is_empty())
            .collect::<Vec<_>>();

        Ok(Self {
            database_url,
            jwt_secret,
            admin_token,
            bind_addr: opt("BIND_ADDR", "127.0.0.1:32010"),
            public_base_url: opt("PUBLIC_BASE_URL", "https://music.lubu.biz.id")
                .trim_end_matches('/')
                .to_string(),
            media_dir: PathBuf::from(opt("MEDIA_DIR", "/var/lib/sonabits/media")),
            releases_dir: PathBuf::from(opt("RELEASES_DIR", "/var/lib/sonabits/releases")),
            cors_origins,
            access_ttl_secs: parse_i64("ACCESS_TTL_SECS", 900),
            refresh_ttl_secs: parse_i64("REFRESH_TTL_SECS", 60 * 60 * 24 * 30),
            media_ttl_secs: parse_i64("MEDIA_TTL_SECS", 60 * 60 * 12),
            max_json_body: parse_usize("MAX_JSON_BODY", 256 * 1024),
            max_upload_body: parse_usize("MAX_UPLOAD_BODY", 200 * 1024 * 1024),
            login_max_fails: parse_i64("LOGIN_MAX_FAILS", 5),
            login_window_secs: parse_i64("LOGIN_WINDOW_SECS", 900),
            ffmpeg_bin: opt("FFMPEG_BIN", "/usr/bin/ffmpeg"),
            ffprobe_bin: opt("FFPROBE_BIN", "/usr/bin/ffprobe"),
        })
    }
}
