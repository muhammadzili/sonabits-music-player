use axum::{
    extract::{Query as AxumQuery, State},
    Json,
};
use serde::Deserialize;
use serde_json::{json, Value};

use crate::{error::ApiError, models::ReleaseRow, security::media_url, state::SharedState};

#[derive(Deserialize)]
pub struct UpdateQuery {
    pub platform: Option<String>,
    pub version_code: Option<i32>,
}

/// In-app update check. The Android client sends its current version_code and
/// receives a signed, short-lived APK URL when a newer release exists.
pub async fn check_update(
    State(st): State<SharedState>,
    AxumQuery(q): AxumQuery<UpdateQuery>,
) -> Result<Json<Value>, ApiError> {
    let platform = q
        .platform
        .map(|p| p.trim().to_lowercase())
        .filter(|p| p == "android")
        .unwrap_or_else(|| "android".to_string());
    let current_code = q.version_code.unwrap_or(0);

    let row: Option<ReleaseRow> = sqlx::query_as(
        "select id, platform, version_name, version_code, apk_path, sha256, size_bytes,
                changelog, is_mandatory, min_supported_version_code, created_at
         from sb_app_releases
         where platform = $1 and is_active = true
         order by version_code desc limit 1",
    )
    .bind(&platform)
    .fetch_optional(&st.db)
    .await?;

    let Some(release) = row else {
        return Ok(Json(json!({
            "update_available": false,
            "mandatory": false,
            "latest": Value::Null,
        })));
    };

    let available = release.version_code > current_code;
    let mandatory =
        available && (release.is_mandatory || current_code < release.min_supported_version_code);

    Ok(Json(json!({
        "update_available": available,
        "mandatory": mandatory,
        "min_supported_version_code": release.min_supported_version_code,
        "latest": {
            "version_name": release.version_name,
            "version_code": release.version_code,
            "size_bytes": release.size_bytes,
            "sha256": release.sha256,
            "changelog": release.changelog,
            "published_at": release.created_at,
            "download_url": media_url(&st.cfg, "release", &release.id.to_string()),
        }
    })))
}
