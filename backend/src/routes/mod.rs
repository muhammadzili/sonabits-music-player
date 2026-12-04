pub mod admin;
pub mod app_release;
pub mod auth;
pub mod playlists;
pub mod songs;

use axum::{
    extract::DefaultBodyLimit,
    routing::{delete, get, post},
    Router,
};

use crate::state::SharedState;

pub fn api_router(max_upload_body: usize) -> Router<SharedState> {
    let admin_routes = Router::new()
        .route("/songs", post(admin::upload_song).get(admin::list_songs))
        .route("/songs/{id}", delete(admin::delete_song))
        .route("/releases", post(admin::upload_release).get(admin::list_releases))
        .route("/stats", get(admin::stats));

    Router::new()
        // ---- auth ----
        .route("/auth/register", post(auth::register))
        .route("/auth/login", post(auth::login))
        .route("/auth/refresh", post(auth::refresh))
        .route("/auth/logout", post(auth::logout))
        .route("/me", get(auth::me).patch(auth::update_me))
        .route("/me/password", post(auth::change_password))
        // ---- catalog ----
        .route("/songs", get(songs::list_songs))
        .route("/songs/{id}", get(songs::get_song))
        .route("/artists/{name}", get(songs::artist_songs))
        // ---- signed media (no auth header needed, token is in the URL) ----
        .route("/media/{kind}/{id}", get(songs::media_get))
        // ---- playlists ----
        .route("/playlists", get(playlists::my_playlists).post(playlists::create_playlist))
        .route("/playlists/public", get(playlists::public_playlists))
        .route(
            "/playlists/{id}",
            get(playlists::get_playlist)
                .patch(playlists::update_playlist)
                .delete(playlists::delete_playlist),
        )
        .route("/playlists/{id}/songs", post(playlists::add_song))
        .route("/playlists/{id}/songs/{song_id}", delete(playlists::remove_song))
        // ---- in-app update ----
        .route("/app/update", get(app_release::check_update))
        // ---- admin (large uploads get their own body limit) ----
        .nest("/admin", admin_routes.route_layer(DefaultBodyLimit::max(max_upload_body)))
        .route("/version", get(version))
}

async fn version() -> axum::Json<serde_json::Value> {
    axum::Json(serde_json::json!({
        "name": "sonabits-api",
        "version": env!("CARGO_PKG_VERSION"),
    }))
}
