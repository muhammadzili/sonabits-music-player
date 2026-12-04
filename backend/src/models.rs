use chrono::{DateTime, Utc};
use serde_json::{json, Value};
use uuid::Uuid;

use crate::{config::Config, security::media_url};

#[derive(Debug, sqlx::FromRow)]
pub struct SongRow {
    pub id: Uuid,
    pub title: String,
    pub artist: String,
    pub album: Option<String>,
    pub duration_sec: i32,
    pub audio_path: String,
    pub audio_low_path: Option<String>,
    pub cover_path: Option<String>,
    pub lyrics_lrc: Option<String>,
    pub has_lyrics: bool,
    pub credits: Vec<String>,
    pub size_bytes: Option<i64>,
    pub sha256: Option<String>,
    pub play_count: i64,
    pub created_at: DateTime<Utc>,
}

pub const SONG_COLUMNS: &str = "id, title, artist, album, duration_sec, audio_path, audio_low_path, \
     cover_path, lyrics_lrc, (lyrics_lrc is not null and lyrics_lrc <> '') as has_lyrics, \
     credits, size_bytes, sha256, play_count, created_at";

/// Columns for list responses: lyrics are omitted from the payload but the
/// `has_lyrics` flag is still computed inside SQL.
pub const SONG_COLUMNS_LIST: &str = "id, title, artist, album, duration_sec, audio_path, audio_low_path, \
     cover_path, null::text as lyrics_lrc, (lyrics_lrc is not null and lyrics_lrc <> '') as has_lyrics, \
     credits, size_bytes, sha256, play_count, created_at";

pub fn song_json(cfg: &Config, row: &SongRow, include_lyrics: bool) -> Value {
    let mut value = json!({
        "id": row.id,
        "title": row.title,
        "artist": row.artist,
        "album": row.album,
        "duration_sec": row.duration_sec,
        "cover_url": row.cover_path.as_ref().map(|_| media_url(cfg, "cover", &row.id.to_string())),
        "stream_url": media_url(cfg, "stream", &row.id.to_string()),
        "stream_url_low": row.audio_low_path.as_ref().map(|_| media_url(cfg, "stream_low", &row.id.to_string())),
        "has_lyrics": row.has_lyrics,
        "credits": row.credits,
        "size_bytes": row.size_bytes,
        "sha256": row.sha256,
        "play_count": row.play_count,
        "created_at": row.created_at,
    });
    if include_lyrics {
        value["lyrics"] = json!(row.lyrics_lrc);
    }
    value
}

#[derive(Debug, sqlx::FromRow)]
pub struct UserRow {
    pub id: Uuid,
    pub email: String,
    pub username: String,
    pub token_version: i32,
    pub created_at: DateTime<Utc>,
}

pub fn user_json(row: &UserRow) -> Value {
    json!({
        "id": row.id,
        "email": row.email,
        "username": row.username,
        "created_at": row.created_at,
    })
}

#[derive(Debug, sqlx::FromRow)]
pub struct PlaylistRow {
    pub id: Uuid,
    pub name: String,
    pub is_public: bool,
    pub owner_id: Uuid,
    pub owner_username: String,
    pub song_ids: Vec<Uuid>,
    pub cover_path: Option<String>,
    pub created_at: DateTime<Utc>,
    pub updated_at: DateTime<Utc>,
}

pub const PLAYLIST_SELECT: &str = "select p.id, p.name, p.is_public, p.owner_id, u.username as owner_username, \
     coalesce(array_agg(ps.song_id order by ps.position) filter (where ps.song_id is not null), '{}') as song_ids, \
     (select s.cover_path from sb_playlist_songs ps2 join sb_songs s on s.id = ps2.song_id \
        where ps2.playlist_id = p.id order by ps2.position limit 1) as cover_path, \
     p.created_at, p.updated_at \
     from sb_playlists p \
     join sb_users u on u.id = p.owner_id \
     left join sb_playlist_songs ps on ps.playlist_id = p.id";

pub fn playlist_json(cfg: &Config, row: &PlaylistRow) -> Value {
    json!({
        "id": row.id,
        "name": row.name,
        "is_public": row.is_public,
        "owner_id": row.owner_id,
        "owner_username": row.owner_username,
        "song_ids": row.song_ids,
        "song_count": row.song_ids.len(),
        "cover_url": row.cover_path.as_ref().map(|_| media_url(cfg, "cover", &row.id.to_string())),
        "created_at": row.created_at,
        "updated_at": row.updated_at,
    })
}

#[allow(dead_code)]
#[derive(Debug, sqlx::FromRow)]
pub struct ReleaseRow {
    pub id: Uuid,
    pub platform: String,
    pub version_name: String,
    pub version_code: i32,
    pub apk_path: String,
    pub sha256: String,
    pub size_bytes: i64,
    pub changelog: Vec<String>,
    pub is_mandatory: bool,
    pub min_supported_version_code: i32,
    pub created_at: DateTime<Utc>,
}

#[derive(Debug, sqlx::FromRow)]
pub struct RefreshRow {
    pub id: Uuid,
    pub user_id: Uuid,
    pub family: Uuid,
    pub expires_at: DateTime<Utc>,
    pub revoked_at: Option<DateTime<Utc>>,
}
