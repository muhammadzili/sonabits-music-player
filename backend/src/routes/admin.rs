use std::{path::Path as StdPath, path::PathBuf};

use axum::{
    extract::{multipart::Field, Multipart, Path, State},
    Json,
};
use serde_json::{json, Value};
use sha2::{Digest, Sha256};
use tokio::io::AsyncWriteExt;
use uuid::Uuid;

use crate::{
    auth::AdminAuth,
    error::ApiError,
    models::{song_json, ReleaseRow, SongRow, SONG_COLUMNS},
    state::SharedState,
};

const MAX_AUDIO_BYTES: u64 = 120 * 1024 * 1024;
const MAX_COVER_BYTES: u64 = 8 * 1024 * 1024;
const MAX_APK_BYTES: u64 = 180 * 1024 * 1024;

async fn save_field(field: Field<'_>, dest: &PathBuf, max_bytes: u64) -> Result<(u64, String), ApiError> {
    let mut file = tokio::fs::File::create(dest).await?;
    let mut hasher = Sha256::new();
    let mut size = 0u64;
    let mut field = field;
    while let Some(chunk) = field
        .chunk()
        .await
        .map_err(|e| ApiError::BadRequest(format!("gagal membaca upload: {e}")))?
    {
        size += chunk.len() as u64;
        if size > max_bytes {
            drop(file);
            let _ = tokio::fs::remove_file(dest).await;
            return Err(ApiError::BadRequest(format!(
                "File terlalu besar (maks {} MB).",
                max_bytes / 1024 / 1024
            )));
        }
        hasher.update(&chunk);
        file.write_all(&chunk).await?;
    }
    file.flush().await?;
    Ok((size, hex::encode(hasher.finalize())))
}

async fn hash_file(path: &StdPath) -> Result<(u64, String), ApiError> {
    use tokio::io::AsyncReadExt;
    let mut file = tokio::fs::File::open(path).await?;
    let mut hasher = Sha256::new();
    let mut buf = vec![0u8; 128 * 1024];
    let mut size = 0u64;
    loop {
        let n = file.read(&mut buf).await?;
        if n == 0 {
            break;
        }
        size += n as u64;
        hasher.update(&buf[..n]);
    }
    Ok((size, hex::encode(hasher.finalize())))
}

async fn ffprobe_duration(st: &SharedState, path: &StdPath) -> Result<i32, ApiError> {
    let out = tokio::process::Command::new(&st.cfg.ffprobe_bin)
        .args([
            "-v",
            "error",
            "-show_entries",
            "format=duration",
            "-of",
            "default=nw=1:nk=1",
        ])
        .arg(path)
        .output()
        .await
        .map_err(|e| ApiError::internal(format!("ffprobe tidak bisa dijalankan: {e}")))?;

    if !out.status.success() {
        return Err(ApiError::BadRequest(
            "File audio tidak valid / tidak bisa dibaca.".into(),
        ));
    }
    let raw = String::from_utf8_lossy(&out.stdout).trim().to_string();
    raw.parse::<f64>()
        .map(|v| v.round() as i32)
        .map_err(|_| ApiError::BadRequest("Durasi audio tidak terdeteksi.".into()))
}

async fn ffmpeg(st: &SharedState, args: &[String]) -> Result<(), ApiError> {
    let out = tokio::process::Command::new(&st.cfg.ffmpeg_bin)
        .args(args)
        .output()
        .await
        .map_err(|e| ApiError::internal(format!("ffmpeg tidak bisa dijalankan: {e}")))?;
    if !out.status.success() {
        return Err(ApiError::BadRequest(format!(
            "ffmpeg gagal: {}",
            String::from_utf8_lossy(&out.stderr)
                .lines()
                .last()
                .unwrap_or("unknown")
        )));
    }
    Ok(())
}

fn parse_list(raw: &str) -> Vec<String> {
    let trimmed = raw.trim();
    if trimmed.is_empty() {
        return vec![];
    }
    if trimmed.starts_with('[') {
        if let Ok(Value::Array(items)) = serde_json::from_str::<Value>(trimmed) {
            return items
                .into_iter()
                .filter_map(|v| v.as_str().map(|s| s.trim().to_string()))
                .filter(|s| !s.is_empty())
                .collect();
        }
    }
    trimmed
        .split(['\n', ','])
        .map(|s| s.trim().to_string())
        .filter(|s| !s.is_empty())
        .collect()
}

fn parse_bool(raw: Option<String>) -> bool {
    matches!(
        raw.unwrap_or_default().trim().to_lowercase().as_str(),
        "true" | "1" | "yes" | "on"
    )
}

pub async fn upload_song(
    State(st): State<SharedState>,
    _admin: AdminAuth,
    mut multipart: Multipart,
) -> Result<Json<Value>, ApiError> {
    let id = Uuid::new_v4();
    let tmp_dir = st.cfg.media_dir.join("tmp");
    let audio_dir = st.cfg.media_dir.join("audio");
    let cover_dir = st.cfg.media_dir.join("covers");
    for dir in [&tmp_dir, &audio_dir, &cover_dir] {
        tokio::fs::create_dir_all(dir).await?;
    }

    let audio_tmp = tmp_dir.join(format!("{id}.audio"));
    let cover_tmp = tmp_dir.join(format!("{id}.cover"));

    let mut title: Option<String> = None;
    let mut artist: Option<String> = None;
    let mut album: Option<String> = None;
    let mut lyrics: Option<String> = None;
    let mut credits: Vec<String> = vec![];
    let mut duration: Option<i32> = None;
    let mut audio_ok = false;
    let mut cover_ok = false;

    while let Some(field) = multipart
        .next_field()
        .await
        .map_err(|e| ApiError::BadRequest(format!("multipart tidak valid: {e}")))?
    {
        let name = field.name().unwrap_or_default().to_string();
        match name.as_str() {
            "audio" => {
                save_field(field, &audio_tmp, MAX_AUDIO_BYTES).await?;
                audio_ok = true;
            }
            "cover" => {
                if save_field(field, &cover_tmp, MAX_COVER_BYTES).await.is_ok() {
                    cover_ok = true;
                }
            }
            "title" => title = Some(field.text().await.map_err(bad_field)?),
            "artist" => artist = Some(field.text().await.map_err(bad_field)?),
            "album" => album = Some(field.text().await.map_err(bad_field)?),
            "lyrics" => lyrics = Some(field.text().await.map_err(bad_field)?),
            "credits" => {
                let raw = field.text().await.map_err(bad_field)?;
                credits = parse_list(&raw);
            }
            "duration_sec" => {
                duration = field.text().await.ok().and_then(|s| s.trim().parse().ok());
            }
            _ => {}
        }
    }

    if !audio_ok {
        return Err(ApiError::BadRequest("File audio wajib diunggah.".into()));
    }

    let title = title.unwrap_or_default().trim().to_string();
    let artist = artist.unwrap_or_default().trim().to_string();
    if title.is_empty() || artist.is_empty() {
        cleanup(&[&audio_tmp, &cover_tmp]).await;
        return Err(ApiError::BadRequest("Judul dan artis wajib diisi.".into()));
    }
    if title.len() > 200 || artist.len() > 200 {
        cleanup(&[&audio_tmp, &cover_tmp]).await;
        return Err(ApiError::BadRequest("Judul/artis terlalu panjang.".into()));
    }

    let duration_sec = match duration {
        Some(d) if d > 0 => d,
        _ => match ffprobe_duration(&st, &audio_tmp).await {
            Ok(d) => d,
            Err(e) => {
                cleanup(&[&audio_tmp, &cover_tmp]).await;
                return Err(e);
            }
        },
    };

    // Normalize everything to mp3: 192 kbps for streaming, 96 kbps for the
    // Data Saver mode in the app.
    let audio_name = format!("{id}.mp3");
    let low_name = format!("{id}.low.mp3");
    let audio_path = audio_dir.join(&audio_name);
    let low_path = audio_dir.join(&low_name);

    let high_args: Vec<String> = vec![
        "-hide_banner".into(), "-loglevel".into(), "error".into(), "-y".into(),
        "-i".into(), audio_tmp.to_string_lossy().into_owned(),
        "-vn".into(), "-map_metadata".into(), "-1".into(),
        "-c:a".into(), "libmp3lame".into(), "-b:a".into(), "192k".into(),
        audio_path.to_string_lossy().into_owned(),
    ];
    if let Err(e) = ffmpeg(&st, &high_args).await {
        cleanup(&[&audio_tmp, &cover_tmp]).await;
        return Err(e);
    }

    let low_args: Vec<String> = vec![
        "-hide_banner".into(), "-loglevel".into(), "error".into(), "-y".into(),
        "-i".into(), audio_path.to_string_lossy().into_owned(),
        "-c:a".into(), "libmp3lame".into(), "-b:a".into(), "96k".into(),
        low_path.to_string_lossy().into_owned(),
    ];
    let low_ok = ffmpeg(&st, &low_args).await.is_ok();

    let cover_name = format!("{id}.jpg");
    let cover_path = cover_dir.join(&cover_name);
    let mut cover_stored = false;
    if cover_ok {
        let cover_args: Vec<String> = vec![
            "-hide_banner".into(), "-loglevel".into(), "error".into(), "-y".into(),
            "-i".into(), cover_tmp.to_string_lossy().into_owned(),
            "-vf".into(),
            "scale=600:600:force_original_aspect_ratio=decrease".into(),
            "-q:v".into(), "4".into(),
            cover_path.to_string_lossy().into_owned(),
        ];
        cover_stored = ffmpeg(&st, &cover_args).await.is_ok();
    }

    let (size_bytes, sha256) = hash_file(&audio_path).await?;

    let row: SongRow = sqlx::query_as(
        "insert into sb_songs
            (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
             lyrics_lrc, credits, size_bytes, sha256, is_active)
         values ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11,$12,true)
         returning id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
                   lyrics_lrc, (lyrics_lrc is not null and lyrics_lrc <> '') as has_lyrics,
                   credits, size_bytes, sha256, play_count, created_at",
    )
    .bind(id)
    .bind(&title)
    .bind(&artist)
    .bind(album.map(|a| a.trim().to_string()).filter(|a| !a.is_empty()))
    .bind(duration_sec)
    .bind(&audio_name)
    .bind(if low_ok { Some(low_name.as_str()) } else { None })
    .bind(if cover_stored { Some(cover_name.as_str()) } else { None })
    .bind(lyrics.map(|l| l.trim().to_string()).filter(|l| !l.is_empty()))
    .bind(&credits)
    .bind(size_bytes as i64)
    .bind(&sha256)
    .fetch_one(&st.db)
    .await?;

    cleanup(&[&audio_tmp, &cover_tmp]).await;

    Ok(Json(json!({ "song": song_json(&st.cfg, &row, true), "sha256": sha256 })))
}

fn bad_field(e: axum::extract::multipart::MultipartError) -> ApiError {
    ApiError::BadRequest(format!("field tidak valid: {e}"))
}

async fn cleanup(paths: &[&PathBuf]) {
    for p in paths {
        let _ = tokio::fs::remove_file(p).await;
    }
}

pub async fn list_songs(
    State(st): State<SharedState>,
    _admin: AdminAuth,
) -> Result<Json<Value>, ApiError> {
    let sql = format!(
        "select {SONG_COLUMNS} from sb_songs order by created_at desc limit 200"
    );
    let rows: Vec<SongRow> = sqlx::query_as(&sql).fetch_all(&st.db).await?;
    let items: Vec<Value> = rows
        .iter()
        .map(|r| {
            let mut v = song_json(&st.cfg, r, false);
            v["audio_path"] = json!(r.audio_path);
            v["cover_path"] = json!(r.cover_path);
            v
        })
        .collect();
    Ok(Json(json!({ "items": items, "total": items.len() })))
}

pub async fn delete_song(
    State(st): State<SharedState>,
    _admin: AdminAuth,
    Path(id): Path<Uuid>,
) -> Result<Json<Value>, ApiError> {
    let row: Option<(String, Option<String>, Option<String>)> = sqlx::query_as(
        "select audio_path, audio_low_path, cover_path from sb_songs where id = $1",
    )
    .bind(id)
    .fetch_optional(&st.db)
    .await?;

    let Some((audio_path, low_path, cover_path)) = row else {
        return Err(ApiError::NotFound("Lagu tidak ditemukan.".into()));
    };

    sqlx::query("delete from sb_songs where id = $1")
        .bind(id)
        .execute(&st.db)
        .await?;

    let _ = tokio::fs::remove_file(st.cfg.media_dir.join("audio").join(&audio_path)).await;
    if let Some(low) = low_path {
        let _ = tokio::fs::remove_file(st.cfg.media_dir.join("audio").join(low)).await;
    }
    if let Some(cover) = cover_path {
        let _ = tokio::fs::remove_file(st.cfg.media_dir.join("covers").join(cover)).await;
    }

    Ok(Json(json!({ "ok": true, "deleted": id })))
}

pub async fn upload_release(
    State(st): State<SharedState>,
    _admin: AdminAuth,
    mut multipart: Multipart,
) -> Result<Json<Value>, ApiError> {
    tokio::fs::create_dir_all(&st.cfg.releases_dir).await?;
    let tmp_dir = st.cfg.media_dir.join("tmp");
    tokio::fs::create_dir_all(&tmp_dir).await?;

    let tmp_apk = tmp_dir.join(format!("{}.apk", Uuid::new_v4()));
    let mut version_name: Option<String> = None;
    let mut version_code: Option<i32> = None;
    let mut changelog: Vec<String> = vec![];
    let mut is_mandatory = false;
    let mut min_supported: i32 = 0;
    let mut apk_ok = false;

    while let Some(field) = multipart
        .next_field()
        .await
        .map_err(|e| ApiError::BadRequest(format!("multipart tidak valid: {e}")))?
    {
        let name = field.name().unwrap_or_default().to_string();
        match name.as_str() {
            "apk" => {
                save_field(field, &tmp_apk, MAX_APK_BYTES).await?;
                apk_ok = true;
            }
            "version_name" => {
                version_name = field.text().await.ok().map(|s| s.trim().to_string())
            }
            "version_code" => version_code = field.text().await.ok().and_then(|s| s.trim().parse().ok()),
            "changelog" => {
                let raw = field.text().await.map_err(bad_field)?;
                changelog = parse_list(&raw);
            }
            "is_mandatory" => is_mandatory = parse_bool(field.text().await.ok()),
            "min_supported_version_code" => {
                min_supported = field.text().await.ok().and_then(|s| s.trim().parse().ok()).unwrap_or(0)
            }
            _ => {}
        }
    }

    if !apk_ok {
        return Err(ApiError::BadRequest("File APK wajib diunggah.".into()));
    }
    let (Some(version_name), Some(version_code)) = (version_name, version_code) else {
        cleanup(&[&tmp_apk]).await;
        return Err(ApiError::BadRequest("version_name & version_code wajib.".into()));
    };

    // Verify it is really an APK (zip container).
    let head = tokio::fs::read(&tmp_apk).await?;
    if head.len() < 4 || &head[0..2] != b"PK" {
        cleanup(&[&tmp_apk]).await;
        return Err(ApiError::BadRequest("File bukan APK yang valid.".into()));
    }
    drop(head);

    let apk_name = format!("sonabits-{version_code}.apk");
    let dest = st.cfg.releases_dir.join(&apk_name);
    tokio::fs::rename(&tmp_apk, &dest).await?;
    let (size_bytes, sha256) = hash_file(&dest).await?;

    let row: ReleaseRow = sqlx::query_as(
        "insert into sb_app_releases
            (platform, version_name, version_code, apk_path, sha256, size_bytes,
             changelog, is_mandatory, min_supported_version_code, is_active)
         values ('android',$1,$2,$3,$4,$5,$6,$7,$8,true)
         on conflict (platform, version_code) do update set
            version_name = excluded.version_name,
            apk_path = excluded.apk_path,
            sha256 = excluded.sha256,
            size_bytes = excluded.size_bytes,
            changelog = excluded.changelog,
            is_mandatory = excluded.is_mandatory,
            min_supported_version_code = excluded.min_supported_version_code,
            is_active = true,
            created_at = now()
         returning id, platform, version_name, version_code, apk_path, sha256, size_bytes,
                   changelog, is_mandatory, min_supported_version_code, created_at",
    )
    .bind(&version_name)
    .bind(version_code)
    .bind(&apk_name)
    .bind(&sha256)
    .bind(size_bytes as i64)
    .bind(&changelog)
    .bind(is_mandatory)
    .bind(min_supported)
    .fetch_one(&st.db)
    .await?;

    Ok(Json(json!({
        "release": {
            "id": row.id,
            "version_name": row.version_name,
            "version_code": row.version_code,
            "size_bytes": row.size_bytes,
            "sha256": row.sha256,
            "changelog": row.changelog,
            "is_mandatory": row.is_mandatory,
            "min_supported_version_code": row.min_supported_version_code,
        }
    })))
}

pub async fn list_releases(
    State(st): State<SharedState>,
    _admin: AdminAuth,
) -> Result<Json<Value>, ApiError> {
    let rows: Vec<ReleaseRow> = sqlx::query_as(
        "select id, platform, version_name, version_code, apk_path, sha256, size_bytes,
                changelog, is_mandatory, min_supported_version_code, created_at
         from sb_app_releases order by version_code desc",
    )
    .fetch_all(&st.db)
    .await?;

    let items: Vec<Value> = rows
        .iter()
        .map(|r| {
            json!({
                "id": r.id,
                "platform": r.platform,
                "version_name": r.version_name,
                "version_code": r.version_code,
                "size_bytes": r.size_bytes,
                "sha256": r.sha256,
                "changelog": r.changelog,
                "is_mandatory": r.is_mandatory,
                "min_supported_version_code": r.min_supported_version_code,
                "created_at": r.created_at,
            })
        })
        .collect();
    Ok(Json(json!({ "items": items })))
}

pub async fn stats(
    State(st): State<SharedState>,
    _admin: AdminAuth,
) -> Result<Json<Value>, ApiError> {
    let users: i64 = sqlx::query_scalar("select count(*) from sb_users").fetch_one(&st.db).await?;
    let songs: i64 = sqlx::query_scalar("select count(*) from sb_songs where is_active").fetch_one(&st.db).await?;
    let playlists: i64 = sqlx::query_scalar("select count(*) from sb_playlists").fetch_one(&st.db).await?;
    let releases: i64 = sqlx::query_scalar("select count(*) from sb_app_releases where is_active").fetch_one(&st.db).await?;
    let plays: i64 = sqlx::query_scalar("select coalesce(sum(play_count),0)::bigint from sb_songs").fetch_one(&st.db).await?;
    let bytes: i64 = sqlx::query_scalar("select coalesce(sum(size_bytes),0)::bigint from sb_songs").fetch_one(&st.db).await?;

    Ok(Json(json!({
        "users": users,
        "songs": songs,
        "playlists": playlists,
        "releases": releases,
        "total_plays": plays,
        "library_bytes": bytes,
    })))
}
