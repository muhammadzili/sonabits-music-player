use std::{
    collections::HashMap,
    sync::{Arc, Mutex},
    time::{Duration, Instant},
};

use sqlx::PgPool;

use crate::config::Config;

pub struct RateLimiter {
    buckets: Mutex<HashMap<String, Bucket>>,
}

struct Bucket {
    tokens: f64,
    last: Instant,
}

impl RateLimiter {
    pub fn new() -> Self {
        Self {
            buckets: Mutex::new(HashMap::new()),
        }
    }

    /// Token bucket. Returns true when the request is allowed.
    pub fn check(&self, key: &str, limit: f64, per: Duration) -> bool {
        let now = Instant::now();
        let mut map = match self.buckets.lock() {
            Ok(m) => m,
            Err(poisoned) => poisoned.into_inner(),
        };

        if map.len() > 20_000 {
            map.retain(|_, b| now.duration_since(b.last) < Duration::from_secs(1800));
        }

        let rate = limit / per.as_secs_f64().max(1.0);
        let bucket = map.entry(key.to_string()).or_insert(Bucket {
            tokens: limit,
            last: now,
        });

        let elapsed = now.duration_since(bucket.last).as_secs_f64();
        bucket.tokens = (bucket.tokens + elapsed * rate).min(limit);
        bucket.last = now;

        if bucket.tokens >= 1.0 {
            bucket.tokens -= 1.0;
            true
        } else {
            false
        }
    }
}

pub struct AppState {
    pub cfg: Config,
    pub db: PgPool,
    pub limiter: RateLimiter,
}

pub type SharedState = Arc<AppState>;
