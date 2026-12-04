use axum::{
    extract::{Path, Query as AxumQuery, State},
    http::HeaderMap,
    response::Response,
    Json,
};
use serde::Deserialize;
use serde_json::{json, Value};
use uuid::Uuid;

use crate::{
    error::ApiError,
    media::{serve_file, FileSpec},
    models::{song_json, SongRow, SONG_COLUMNS, SONG_COLUMNS_LIST},
    security::{client_ip, verify_media_token},
    state::SharedState,
};

#[derive(Deserialize)]
pub struct SongQuery {
    pub q: Option<String>,
    pub artist: Option<String>,
    pub ids: Option<String>,
    pub order: Option<String>,
    pub limit: Option<i64>,
    pub offset: Option<i64>,
}

#[derive(Deserialize)]
pub struct MediaQuery {
    pub t: String,
    #[serde(default)]
    pub q: Option<String>,
}

fn order_clause(order: Option<&str>) -> &'static str {
    match order.unwrap_or("new") {
        "popular" => "play_count desc, created_at desc",
        "title" => "lower(title) asc",
        "artist" => "lower(artist) asc, lower(title) asc",
        "shuffle" => "random()",
        _ => "created_at desc",
    }
}

fn clean_query(raw: Option<String>) -> Option<String> {
    raw.map(|s| s.trim().to_string())
        .filter(|s| !s.is_empty() && s.len() <= 80)
}

pub async fn list_songs(
    State(st): State<SharedState>,
    AxumQuery(q): AxumQuery<SongQuery>,
) -> Result<Json<Value>, ApiError> {
    let search = clean_query(q.q);
    let artist = clean_query(q.artist);
    let limit = q.limit.unwrap_or(60).clamp(1, 200);
    let offset = q.offset.unwrap_or(0).max(0);
    let order = order_clause(q.order.as_deref());

    let filter = "where s.is_active = true
        and ($1::text is null or s.title ilike '%' || $1 || '%'
             or s.artist ilike '%' || $1 || '%'
             or s.album ilike '%' || $1 || '%')
        and ($2::text is null or lower(s.artist) = lower($2))
        and ($3::uuid[] is null or s.id = any($3))";

    let ids: Option<Vec<Uuid>> = q
        .ids
        .as_deref()
        .map(|raw| {
            raw.split(',')
                .filter_map(|part| Uuid::parse_str(part.trim()).ok())
                .take(50)
                .collect::<Vec<_>>()
        })
        .filter(|v| !v.is_empty());

    let rows_sql = format!(
        "select {SONG_COLUMNS_LIST} from sb_songs s {filter} order by {order} limit $4 offset $5"
    );
    let rows: Vec<SongRow> = sqlx::query_as(&rows_sql)
        .bind(&search)
        .bind(&artist)
        .bind(&ids)
        .bind(limit)
        .bind(offset)
        .fetch_all(&st.db)
        .await?;

    let count_sql = format!("select count(*) from sb_songs s {filter}");
    let total: i64 = sqlx::query_scalar(&count_sql)
        .bind(&search)
        .bind(&artist)
        .bind(&ids)
        .fetch_one(&st.db)
        .await?;

    let items: Vec<Value> = rows
        .iter()
        .map(|row| song_json(&st.cfg, row, false))
        .collect();

    Ok(Json(json!({
        "items": items,
        "total": total,
        "limit": limit,
        "offset": offset,
    })))
}

pub async fn get_song(
    State(st): State<SharedState>,
    Path(id): Path<Uuid>,
) -> Result<Json<Value>, ApiError> {
    let sql = format!("select {SONG_COLUMNS} from sb_songs where id = $1 and is_active = true");
    let row: Option<SongRow> = sqlx::query_as(&sql).bind(id).fetch_optional(&st.db).await?;
    let row = row.ok_or_else(|| ApiError::NotFound("Lagu tidak ditemukan.".into()))?;
    Ok(Json(json!({ "song": song_json(&st.cfg, &row, true) })))
}

pub async fn artist_songs(
    State(st): State<SharedState>,
    Path(name): Path<String>,
    AxumQuery(q): AxumQuery<SongQuery>,
) -> Result<Json<Value>, ApiError> {
    let limit = q.limit.unwrap_or(100).clamp(1, 200);
    let sql = format!(
        "select {SONG_COLUMNS_LIST} from sb_songs
         where is_active = true and lower(artist) = lower($1)
         order by lower(title) asc limit $2"
    );
    let rows: Vec<SongRow> = sqlx::query_as(&sql)
        .bind(&name)
        .bind(limit)
        .fetch_all(&st.db)
        .await?;
    let items: Vec<Value> = rows.iter().map(|r| song_json(&st.cfg, r, false)).collect();
    Ok(Json(json!({ "artist": name, "items": items, "total": items.len() })))
}

/// Single handler for every signed media resource:
/// `/api/v1/media/{stream|stream_low|cover|release}/{id}?t=<signed token>`
pub async fn media_get(
    State(st): State<SharedState>,
    Path((kind, id)): Path<(String, Uuid)>,
    AxumQuery(q): AxumQuery<MediaQuery>,
    headers: HeaderMap,
) -> Result<Response, ApiError> {
    let ip = client_ip(&headers, None).to_string();
    if !st
        .limiter
        .check(&format!("media:{ip}"), 1200.0, std::time::Duration::from_secs(60))
    {
        return Err(ApiError::TooMany("Terlalu banyak permintaan.".into()));
    }

    let claims = verify_media_token(&st.cfg, q.t.trim(), &kind)?;
    if claims.sub != id.to_string() {
        return Err(ApiError::Unauthorized("Tautan media tidak cocok.".into()));
    }

    match kind.as_str() {
        "stream" | "stream_low" => {
            let row: Option<(String, Option<String>, Option<String>)> = sqlx::query_as(
                "select audio_path, audio_low_path, sha256 from sb_songs where id = $1 and is_active = true",
            )
            .bind(id)
            .fetch_optional(&st.db)
            .await?;
            let Some((audio_path, audio_low_path, _)) = row else {
                return Err(ApiError::NotFound("Lagu tidak ditemukan.".into()));
            };

            let want_low = kind == "stream_low" || q.q.as_deref() == Some("low");
            let relative = if want_low {
                audio_low_path.unwrap_or(audio_path)
            } else {
                audio_path
            };

            let full_path = st.cfg.media_dir.join("audio").join(relative);
            count_play(&st, id, &headers);
            serve_file(
                &headers,
                FileSpec {
                    path: &full_path,
                    content_type: "audio/mpeg",
                    cache_control: "private, max-age=3600",
                    download_name: None,
                },
            )
            .await
        }
        "cover" => {
            let row: Option<(Option<String>,)> =
                sqlx::query_as("select cover_path from sb_songs where id = $1 and is_active = true")
                    .bind(id)
                    .fetch_optional(&st.db)
                    .await?;
            let cover = row
                .and_then(|(c,)| c)
                .ok_or_else(|| ApiError::NotFound("Cover tidak ditemukan.".into()))?;
            let full_path = st.cfg.media_dir.join("covers").join(cover);
            serve_file(
                &headers,
                FileSpec {
                    path: &full_path,
                    content_type: "image/jpeg",
                    cache_control: "public, max-age=86400",
                    download_name: None,
                },
            )
            .await
        }
        "release" => {
            let row: Option<(String, String)> = sqlx::query_as(
                "select apk_path, version_name from sb_app_releases where id = $1 and is_active = true",
            )
            .bind(id)
            .fetch_optional(&st.db)
            .await?;
            let (apk_path, version_name) = row
                .ok_or_else(|| ApiError::NotFound("Rilis tidak ditemukan.".into()))?;
            let full_path = st.cfg.releases_dir.join(apk_path);
            let file_name = format!("sonabits-{version_name}.apk");
            serve_file(
                &headers,
                FileSpec {
                    path: &full_path,
                    content_type: "application/vnd.android.package-archive",
                    cache_control: "public, max-age=3600",
                    download_name: Some(&file_name),
                },
            )
            .await
        }
        _ => Err(ApiError::NotFound("Jenis media tidak dikenal.".into())),
    }
}

/// Only count a play on a fresh (non-seek) request so range scrubbing does not
/// inflate the counter.
fn count_play(st: &SharedState, song_id: Uuid, headers: &HeaderMap) {
    let is_fresh = match headers.get(axum::http::header::RANGE).and_then(|v| v.to_str().ok()) {
        None => true,
        Some(range) => range.trim_start_matches("bytes=").starts_with("0-"),
    };
    if !is_fresh {
        return;
    }
    let db = st.db.clone();
    tokio::spawn(async move {
        let _ = sqlx::query("update sb_songs set play_count = play_count + 1 where id = $1")
            .bind(song_id)
            .execute(&db)
            .await;
    });
}
