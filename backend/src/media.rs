use std::{path::Path, time::SystemTime};

use axum::{
    body::Body,
    http::{header, HeaderMap, HeaderValue, StatusCode},
    response::Response,
};
use tokio::io::{AsyncReadExt, AsyncSeekExt};
use tokio_util::io::ReaderStream;

use crate::error::ApiError;

pub struct FileSpec<'a> {
    pub path: &'a Path,
    pub content_type: &'a str,
    pub cache_control: &'a str,
    pub download_name: Option<&'a str>,
}

/// Serves a file from disk with HTTP Range support (required for seeking in
/// ExoPlayer) and ETag/304 handling.
pub async fn serve_file(headers: &HeaderMap, spec: FileSpec<'_>) -> Result<Response, ApiError> {
    let meta = tokio::fs::metadata(spec.path)
        .await
        .map_err(|_| ApiError::NotFound("File tidak ditemukan.".into()))?;
    if !meta.is_file() {
        return Err(ApiError::NotFound("File tidak ditemukan.".into()));
    }

    let total = meta.len();
    let modified = meta
        .modified()
        .ok()
        .and_then(|t| t.duration_since(SystemTime::UNIX_EPOCH).ok())
        .map(|d| d.as_secs())
        .unwrap_or(0);
    let etag = format!("\"{total:x}-{modified:x}\"");

    if let Some(inm) = headers.get(header::IF_NONE_MATCH).and_then(|v| v.to_str().ok()) {
        if inm.split(',').any(|candidate| candidate.trim() == etag) {
            let mut res = Response::new(Body::empty());
            *res.status_mut() = StatusCode::NOT_MODIFIED;
            res.headers_mut()
                .insert(header::ETAG, HeaderValue::from_str(&etag).unwrap());
            return Ok(res);
        }
    }

    let range_header = headers
        .get(header::RANGE)
        .and_then(|v| v.to_str().ok())
        .map(|s| s.to_string());

    let (start, end) = match range_header.as_deref() {
        Some(raw) => match parse_range(raw, total) {
            Some(bounds) => bounds,
            None => {
                let mut res = Response::new(Body::empty());
                *res.status_mut() = StatusCode::RANGE_NOT_SATISFIABLE;
                res.headers_mut().insert(
                    header::CONTENT_RANGE,
                    HeaderValue::from_str(&format!("bytes */{total}")).unwrap(),
                );
                return Ok(res);
            }
        },
        None => (0, total.saturating_sub(1)),
    };

    let len = if total == 0 { 0 } else { end - start + 1 };
    let mut file = tokio::fs::File::open(spec.path).await?;
    if start > 0 {
        file.seek(std::io::SeekFrom::Start(start)).await?;
    }
    let stream = ReaderStream::new(file.take(len));

    let mut res = Response::new(Body::from_stream(stream));
    *res.status_mut() = if range_header.is_some() {
        StatusCode::PARTIAL_CONTENT
    } else {
        StatusCode::OK
    };

    let headers = res.headers_mut();
    headers.insert(
        header::CONTENT_TYPE,
        HeaderValue::from_str(spec.content_type)
            .unwrap_or_else(|_| HeaderValue::from_static("application/octet-stream")),
    );
    headers.insert(header::ACCEPT_RANGES, HeaderValue::from_static("bytes"));
    headers.insert(
        header::CONTENT_LENGTH,
        HeaderValue::from_str(&len.to_string()).unwrap(),
    );
    headers.insert(header::ETAG, HeaderValue::from_str(&etag).unwrap());
    headers.insert(
        header::CACHE_CONTROL,
        HeaderValue::from_str(spec.cache_control)
            .unwrap_or_else(|_| HeaderValue::from_static("private, max-age=0")),
    );
    if range_header.is_some() {
        headers.insert(
            header::CONTENT_RANGE,
            HeaderValue::from_str(&format!("bytes {start}-{end}/{total}")).unwrap(),
        );
    }
    if let Some(name) = spec.download_name {
        headers.insert(
            header::CONTENT_DISPOSITION,
            HeaderValue::from_str(&format!("attachment; filename=\"{name}\""))
                .unwrap_or_else(|_| HeaderValue::from_static("attachment")),
        );
    } else {
        headers.insert(header::CONTENT_DISPOSITION, HeaderValue::from_static("inline"));
    }

    Ok(res)
}

/// Parses a single-range `bytes=` header. Multi-range is intentionally
/// rejected (416) instead of silently mangled.
fn parse_range(value: &str, total: u64) -> Option<(u64, u64)> {
    let rest = value.trim().strip_prefix("bytes=")?;
    if rest.contains(',') || total == 0 {
        return None;
    }
    let (raw_start, raw_end) = rest.split_once('-')?;

    let (start, end) = if raw_start.is_empty() {
        let suffix: u64 = raw_end.trim().parse().ok()?;
        if suffix == 0 {
            return None;
        }
        (total.saturating_sub(suffix), total - 1)
    } else {
        let start: u64 = raw_start.trim().parse().ok()?;
        let end = if raw_end.trim().is_empty() {
            total - 1
        } else {
            raw_end.trim().parse::<u64>().ok()?.min(total - 1)
        };
        (start, end)
    };

    if start > end || start >= total {
        return None;
    }
    Some((start, end))
}

#[cfg(test)]
mod tests {
    use super::parse_range;

    #[test]
    fn parses_plain_range() {
        assert_eq!(parse_range("bytes=0-99", 1000), Some((0, 99)));
        assert_eq!(parse_range("bytes=100-", 1000), Some((100, 999)));
        assert_eq!(parse_range("bytes=-100", 1000), Some((900, 999)));
    }

    #[test]
    fn rejects_multi_and_out_of_bounds() {
        assert_eq!(parse_range("bytes=0-10,20-30", 1000), None);
        assert_eq!(parse_range("bytes=5000-6000", 1000), None);
        assert_eq!(parse_range("garbage", 1000), None);
    }
}
