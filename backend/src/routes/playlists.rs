use axum::{
    extract::{Path, Query as AxumQuery, State},
    Json,
};
use serde::Deserialize;
use serde_json::{json, Value};
use uuid::Uuid;

use crate::{
    auth::AuthUser,
    error::ApiError,
    models::{playlist_json, PlaylistRow, PLAYLIST_SELECT},
    state::SharedState,
};

#[derive(Deserialize)]
pub struct PublicQuery {
    pub q: Option<String>,
    pub limit: Option<i64>,
}

#[derive(Deserialize)]
pub struct CreatePlaylistReq {
    pub name: String,
    #[serde(default)]
    pub is_public: bool,
}

#[derive(Deserialize)]
pub struct UpdatePlaylistReq {
    pub name: Option<String>,
    pub is_public: Option<bool>,
}

#[derive(Deserialize)]
pub struct AddSongReq {
    pub song_id: Uuid,
}

fn clean_name(raw: &str) -> Result<String, ApiError> {
    let name = raw.trim();
    if name.is_empty() || name.chars().count() > 80 {
        return Err(ApiError::BadRequest(
            "Nama playlist 1-80 karakter.".into(),
        ));
    }
    Ok(name.to_string())
}

async fn fetch_playlist(st: &SharedState, id: Uuid) -> Result<PlaylistRow, ApiError> {
    let sql = format!("{PLAYLIST_SELECT} where p.id = $1 group by p.id, u.username");
    let row: Option<PlaylistRow> = sqlx::query_as(&sql).bind(id).fetch_optional(&st.db).await?;
    row.ok_or_else(|| ApiError::NotFound("Playlist tidak ditemukan.".into()))
}

async fn ensure_owner(st: &SharedState, playlist_id: Uuid, user_id: Uuid) -> Result<(), ApiError> {
    let owner: Option<Uuid> =
        sqlx::query_scalar("select owner_id from sb_playlists where id = $1")
            .bind(playlist_id)
            .fetch_optional(&st.db)
            .await?;
    match owner {
        Some(o) if o == user_id => Ok(()),
        Some(_) => Err(ApiError::Forbidden("Bukan playlist kamu.".into())),
        None => Err(ApiError::NotFound("Playlist tidak ditemukan.".into())),
    }
}

pub async fn my_playlists(
    State(st): State<SharedState>,
    user: AuthUser,
) -> Result<Json<Value>, ApiError> {
    let sql = format!(
        "{PLAYLIST_SELECT} where p.owner_id = $1 group by p.id, u.username order by p.updated_at desc"
    );
    let rows: Vec<PlaylistRow> = sqlx::query_as(&sql)
        .bind(user.user_id)
        .fetch_all(&st.db)
        .await?;
    let items: Vec<Value> = rows.iter().map(|r| playlist_json(&st.cfg, r)).collect();
    Ok(Json(json!({ "items": items })))
}

pub async fn public_playlists(
    State(st): State<SharedState>,
    AxumQuery(q): AxumQuery<PublicQuery>,
) -> Result<Json<Value>, ApiError> {
    let search = q
        .q
        .map(|s| s.trim().to_string())
        .filter(|s| !s.is_empty() && s.len() <= 60);
    let limit = q.limit.unwrap_or(4).clamp(1, 50);

    let sql = format!(
        "{PLAYLIST_SELECT} where p.is_public = true
         and ($1::text is null or p.name ilike '%' || $1 || '%')
         group by p.id, u.username order by p.created_at desc limit $2"
    );
    let rows: Vec<PlaylistRow> = sqlx::query_as(&sql)
        .bind(&search)
        .bind(limit)
        .fetch_all(&st.db)
        .await?;
    let items: Vec<Value> = rows.iter().map(|r| playlist_json(&st.cfg, r)).collect();
    Ok(Json(json!({ "items": items })))
}

pub async fn get_playlist(
    State(st): State<SharedState>,
    user: AuthUser,
    Path(id): Path<Uuid>,
) -> Result<Json<Value>, ApiError> {
    let playlist = fetch_playlist(&st, id).await?;
    if playlist.owner_id != user.user_id && !playlist.is_public {
        return Err(ApiError::Forbidden(
            "Playlist ini privat.".into(),
        ));
    }
    Ok(Json(json!({ "playlist": playlist_json(&st.cfg, &playlist) })))
}

pub async fn create_playlist(
    State(st): State<SharedState>,
    user: AuthUser,
    Json(req): Json<CreatePlaylistReq>,
) -> Result<Json<Value>, ApiError> {
    let name = clean_name(&req.name)?;
    let count: i64 = sqlx::query_scalar("select count(*) from sb_playlists where owner_id = $1")
        .bind(user.user_id)
        .fetch_one(&st.db)
        .await?;
    if count >= 200 {
        return Err(ApiError::Conflict(
            "Batas 200 playlist per akun sudah tercapai.".into(),
        ));
    }

    let id: Uuid = sqlx::query_scalar(
        "insert into sb_playlists (owner_id, name, is_public) values ($1, $2, $3) returning id",
    )
    .bind(user.user_id)
    .bind(&name)
    .bind(req.is_public)
    .fetch_one(&st.db)
    .await?;

    let playlist = fetch_playlist(&st, id).await?;
    Ok(Json(json!({ "playlist": playlist_json(&st.cfg, &playlist) })))
}

pub async fn update_playlist(
    State(st): State<SharedState>,
    user: AuthUser,
    Path(id): Path<Uuid>,
    Json(req): Json<UpdatePlaylistReq>,
) -> Result<Json<Value>, ApiError> {
    ensure_owner(&st, id, user.user_id).await?;

    if let Some(name) = req.name.as_deref() {
        let name = clean_name(name)?;
        sqlx::query("update sb_playlists set name = $2 where id = $1")
            .bind(id)
            .bind(&name)
            .execute(&st.db)
            .await?;
    }
    if let Some(is_public) = req.is_public {
        sqlx::query("update sb_playlists set is_public = $2 where id = $1")
            .bind(id)
            .bind(is_public)
            .execute(&st.db)
            .await?;
    }

    let playlist = fetch_playlist(&st, id).await?;
    Ok(Json(json!({ "playlist": playlist_json(&st.cfg, &playlist) })))
}

pub async fn delete_playlist(
    State(st): State<SharedState>,
    user: AuthUser,
    Path(id): Path<Uuid>,
) -> Result<Json<Value>, ApiError> {
    ensure_owner(&st, id, user.user_id).await?;
    sqlx::query("delete from sb_playlists where id = $1")
        .bind(id)
        .execute(&st.db)
        .await?;
    Ok(Json(json!({ "ok": true })))
}

pub async fn add_song(
    State(st): State<SharedState>,
    user: AuthUser,
    Path(id): Path<Uuid>,
    Json(req): Json<AddSongReq>,
) -> Result<Json<Value>, ApiError> {
    ensure_owner(&st, id, user.user_id).await?;

    let song_exists: Option<Uuid> = sqlx::query_scalar("select id from sb_songs where id = $1")
        .bind(req.song_id)
        .fetch_optional(&st.db)
        .await?;
    if song_exists.is_none() {
        return Err(ApiError::NotFound("Lagu tidak ditemukan.".into()));
    }

    let count: i64 =
        sqlx::query_scalar("select count(*) from sb_playlist_songs where playlist_id = $1")
            .bind(id)
            .fetch_one(&st.db)
            .await?;
    if count >= 500 {
        return Err(ApiError::Conflict(
            "Playlist sudah mencapai batas 500 lagu.".into(),
        ));
    }

    sqlx::query(
        "insert into sb_playlist_songs (playlist_id, song_id, position)
         values ($1, $2, coalesce((select max(position) + 1 from sb_playlist_songs where playlist_id = $1), 0))
         on conflict (playlist_id, song_id) do nothing",
    )
    .bind(id)
    .bind(req.song_id)
    .execute(&st.db)
    .await?;

    sqlx::query("update sb_playlists set updated_at = now() where id = $1")
        .bind(id)
        .execute(&st.db)
        .await?;

    let playlist = fetch_playlist(&st, id).await?;
    Ok(Json(json!({ "playlist": playlist_json(&st.cfg, &playlist) })))
}

pub async fn remove_song(
    State(st): State<SharedState>,
    user: AuthUser,
    Path((id, song_id)): Path<(Uuid, Uuid)>,
) -> Result<Json<Value>, ApiError> {
    ensure_owner(&st, id, user.user_id).await?;
    sqlx::query("delete from sb_playlist_songs where playlist_id = $1 and song_id = $2")
        .bind(id)
        .bind(song_id)
        .execute(&st.db)
        .await?;
    let playlist = fetch_playlist(&st, id).await?;
    Ok(Json(json!({ "playlist": playlist_json(&st.cfg, &playlist) })))
}
