mod auth;
mod config;
mod error;
mod media;
mod models;
mod routes;
mod security;
mod state;

use std::{net::SocketAddr, sync::Arc, time::Duration};

use axum::{
    extract::{DefaultBodyLimit, State},
    http::{header, HeaderName, HeaderValue, Method},
    middleware,
    response::{Html, Json, Redirect},
    routing::get,
    Router,
};
use sqlx::postgres::PgPoolOptions;
use tower_http::{cors::CorsLayer, trace::TraceLayer};
use uuid::Uuid;

use crate::{
    config::Config,
    error::ApiError,
    state::{AppState, RateLimiter, SharedState},
};

const ADMIN_HTML: &str = include_str!("../static/admin.html");

const INDEX_HTML: &str = r#"<!doctype html>
<html lang="id"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Sonabits API</title>
<style>body{background:#121212;color:#e0e0e0;font-family:system-ui,sans-serif;display:flex;min-height:100vh;align-items:center;justify-content:center;margin:0}
.card{background:#181818;border:1px solid #282828;border-radius:16px;padding:32px;max-width:460px}
h1{margin:0 0 8px;font-size:20px}a{color:#1db954;text-decoration:none}code{background:#282828;padding:2px 6px;border-radius:6px;font-size:12px}
li{margin:6px 0}</style></head>
<body><div class="card"><h1>Sonabits API</h1>
<p>Backend aktif. Semua CDN audio &amp; data lewat sini, bukan langsung ke Supabase.</p>
<ul>
<li><code>GET /healthz</code> — status</li>
<li><code>GET /api/v1/version</code> — versi</li>
<li><code>POST /api/v1/auth/register|login|refresh</code></li>
<li><code>GET /api/v1/songs</code> · <code>/api/v1/playlists</code> · <code>/api/v1/app/update</code></li>
<li><a href="/admin">/admin</a> — panel upload (butuh admin token)</li>
</ul></div></body></html>"#;

#[tokio::main]
async fn main() {
    dotenvy::dotenv().ok();

    tracing_subscriber::fmt()
        .with_env_filter(
            tracing_subscriber::EnvFilter::try_from_default_env()
                .unwrap_or_else(|_| "sonabits_api=info,tower_http=warn,axum=warn".into()),
        )
        .init();

    let cfg = match Config::from_env() {
        Ok(cfg) => cfg,
        Err(e) => {
            eprintln!("configuration error: {e}");
            std::process::exit(1);
        }
    };

    let pool = PgPoolOptions::new()
        .max_connections(8)
        .acquire_timeout(Duration::from_secs(8))
        .connect(&cfg.database_url)
        .await
        .unwrap_or_else(|e| {
            eprintln!("cannot connect to database: {e}");
            std::process::exit(1);
        });

    if let Err(e) = sqlx::query_scalar::<_, i32>("select 1 from sb_songs limit 1")
        .fetch_optional(&pool)
        .await
    {
        eprintln!("schema check failed (did you run the SQL editor script?): {e}");
        std::process::exit(1);
    }

    tokio::fs::create_dir_all(cfg.media_dir.join("audio"))
        .await
        .expect("media dir");
    tokio::fs::create_dir_all(cfg.media_dir.join("covers"))
        .await
        .expect("media dir");
    tokio::fs::create_dir_all(&cfg.releases_dir)
        .await
        .expect("releases dir");

    let state: SharedState = Arc::new(AppState {
        cfg: cfg.clone(),
        db: pool.clone(),
        limiter: RateLimiter::new(),
    });

    tokio::spawn(maintenance(pool.clone()));

    let app = Router::new()
        .nest("/api/v1", routes::api_router(cfg.max_upload_body))
        .route("/healthz", get(healthz))
        .route("/", get(index))
        .route("/app", get(app_page))
        .route("/app/", get(app_page))
        .route("/app/download", get(app_download))
        .route("/admin", get(admin_page))
        .layer(middleware::from_fn_with_state(
            state.clone(),
            security::security_headers,
        ))
        .layer(TraceLayer::new_for_http())
        .layer(build_cors(&cfg))
        .layer(DefaultBodyLimit::max(cfg.max_json_body))
        .with_state(state);

    let listener = tokio::net::TcpListener::bind(&cfg.bind_addr)
        .await
        .unwrap_or_else(|e| {
            eprintln!("cannot bind {}: {e}", cfg.bind_addr);
            std::process::exit(1);
        });

    tracing::info!(
        bind = %cfg.bind_addr,
        public = %cfg.public_base_url,
        media_dir = %cfg.media_dir.display(),
        "sonabits-api listening"
    );

    axum::serve(
        listener,
        app.into_make_service_with_connect_info::<SocketAddr>(),
    )
    .await
    .expect("server");
}

fn build_cors(cfg: &Config) -> CorsLayer {
    let mut cors = CorsLayer::new()
        .allow_methods([
            Method::GET,
            Method::POST,
            Method::PATCH,
            Method::DELETE,
            Method::OPTIONS,
        ])
        .allow_headers([
            header::AUTHORIZATION,
            header::CONTENT_TYPE,
            HeaderName::from_static("x-admin-token"),
        ])
        .max_age(Duration::from_secs(600));

    if !cfg.cors_origins.is_empty() {
        let origins: Vec<HeaderValue> = cfg
            .cors_origins
            .iter()
            .filter_map(|o| o.parse::<HeaderValue>().ok())
            .collect();
        cors = cors.allow_origin(origins);
    }

    cors
}

const APP_PAGE_HTML: &str = r#"<!doctype html>
<html lang="id"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>Sonabits</title>
<style>
:root{color-scheme:dark}
*{box-sizing:border-box}
body{margin:0;min-height:100vh;display:flex;align-items:center;justify-content:center;background:#0f0f10;color:#ececec;
font-family:system-ui,-apple-system,"Segoe UI",Roboto,sans-serif;-webkit-tap-highlight-color:transparent}
.card{text-align:center;padding:32px;width:100%;max-width:360px}
.logo{width:84px;height:84px;margin:0 auto 22px;border-radius:24px;background:#1db954;display:flex;align-items:center;
justify-content:center;font-size:38px;font-weight:800;color:#07210f;box-shadow:0 10px 30px rgba(29,185,84,.25)}
h1{margin:0 0 6px;font-size:26px;font-weight:700;letter-spacing:-.02em}
p{margin:0 0 26px;color:#8f8f8f;font-size:13px}
a.b{display:inline-block;padding:15px 32px;border-radius:14px;background:#1db954;color:#06210f;font-weight:700;
text-decoration:none;font-size:15px}
a.b:active{transform:scale(.98)}
small{display:block;margin-top:16px;color:#666;font-size:12px}
.empty{padding:15px 32px;border-radius:14px;background:#1a1a1a;color:#777;font-size:14px;display:inline-block}
</style></head><body><div class="card">
<div class="logo">S</div>
<h1>Sonabits</h1>
<p>__SUB__</p>
__ACTION__
</div></body></html>"#;

fn human_mb(bytes: i64) -> String {
    format!("{:.1} MB", bytes as f64 / 1_048_576.0)
}

async fn app_page(State(st): State<SharedState>) -> Html<String> {
    let latest: Option<(String, i32, i64)> = sqlx::query_as(
        "select version_name, version_code, size_bytes
         from sb_app_releases
         where platform = 'android' and is_active = true
         order by version_code desc limit 1",
    )
    .fetch_optional(&st.db)
    .await
    .ok()
    .flatten();

    let (sub, action) = match latest {
        Some((name, code, size)) => (
            format!("v{name} · build {code} · {}", human_mb(size)),
            r#"<a class="b" href="/app/download">Download APK</a>
<small>Android 7.0+ · ARM64</small>"#
                .to_string(),
        ),
        None => (
            "Belum ada build".to_string(),
            r#"<span class="empty">Segera hadir</span>"#.to_string(),
        ),
    };

    Html(
        APP_PAGE_HTML
            .replace("__SUB__", &sub)
            .replace("__ACTION__", &action),
    )
}

async fn app_download(State(st): State<SharedState>) -> Result<Redirect, ApiError> {
    let latest: Option<Uuid> = sqlx::query_scalar(
        "select id from sb_app_releases
         where platform = 'android' and is_active = true
         order by version_code desc limit 1",
    )
    .fetch_optional(&st.db)
    .await?;

    let id = latest.ok_or_else(|| ApiError::NotFound("Belum ada rilis APK.".into()))?;
    Ok(Redirect::to(&security::media_url(&st.cfg, "release", &id.to_string())))
}

async fn healthz(State(st): State<SharedState>) -> Json<serde_json::Value> {
    let db_ok = sqlx::query_scalar::<_, i32>("select 1")
        .fetch_one(&st.db)
        .await
        .is_ok();
    Json(serde_json::json!({
        "status": if db_ok { "ok" } else { "degraded" },
        "db": db_ok,
        "service": "sonabits-api",
        "version": env!("CARGO_PKG_VERSION"),
    }))
}

async fn index() -> Html<&'static str> {
    Html(INDEX_HTML)
}

async fn admin_page() -> impl axum::response::IntoResponse {
    (
        [(
            header::CONTENT_SECURITY_POLICY,
            "default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; img-src 'self' data:; connect-src 'self'; form-action 'self'",
        )],
        Html(ADMIN_HTML),
    )
}

/// Hourly housekeeping: drop stale login attempts, dead refresh tokens and
/// orphaned temp uploads.
async fn maintenance(pool: sqlx::PgPool) {
    let mut ticker = tokio::time::interval(Duration::from_secs(3600));
    loop {
        ticker.tick().await;
        let _ = sqlx::query("delete from sb_login_attempts where created_at < now() - interval '1 day'")
            .execute(&pool)
            .await;
        let _ = sqlx::query(
            "delete from sb_refresh_tokens
             where (revoked_at is not null or expires_at < now())
               and coalesce(revoked_at, expires_at) < now() - interval '30 days'",
        )
        .execute(&pool)
        .await;
    }
}
