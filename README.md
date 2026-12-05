<div align="center">

<img src="assets/icon/sona.png" width="96" alt="Sonabits" />

# Sonabits

**Pemutar musik streaming yang ringan untuk Android — backend sendiri, aplikasi tidak pernah menyentuh database langsung.**

[![Release](https://img.shields.io/github/v/release/muhammadzili/sonabits-music-player?style=flat-square&color=1DB954)](https://github.com/muhammadzili/sonabits-music-player/releases/latest)
[![License](https://img.shields.io/github/license/muhammadzili/sonabits-music-player?style=flat-square)](LICENSE)
![Platform](https://img.shields.io/badge/platform-Android-3DDC84?style=flat-square&logo=android&logoColor=white)
![App](https://img.shields.io/badge/app-Flutter%20%2F%20Dart-02569B?style=flat-square&logo=flutter&logoColor=white)
![Backend](https://img.shields.io/badge/backend-Rust%20%C2%B7%20axum-000000?style=flat-square&logo=rust&logoColor=white)
![Database](https://img.shields.io/badge/database-PostgreSQL-4169E1?style=flat-square&logo=postgresql&logoColor=white)

</div>

---

## Unduh aplikasi

| | |
|---|---|
| **Halaman unduh** | https://music.lubu.biz.id/app |
| **APK langsung** | https://music.lubu.biz.id/app/download |
| **Rilis GitHub** | https://github.com/muhammadzili/sonabits-music-player/releases/latest |

APK disediakan dalam satu varian (arm64-v8a), sudah ditandatangani, ukuran ±16 MB.
Aplikasi punya fitur update di dalam aplikasi: unduh APK, verifikasi sha256, lalu
pemasangan lewat installer Android tanpa keluar ke browser.

## Fitur

- **Streaming musik** dengan latar belakang aktif dan notifikasi pemutar (play/pause/next).
- **Lirik sinkron** yang bisa di-tap untuk melompat ke bagian lagu, di-center otomatis.
- **Pencarian** lagu dan artis, halaman detail artis, playlist pribadi dan publik.
- **Unduh untuk offline** dengan pilihan kualitas, plus **Data Saver** (96 kbps) yang
  berlaku langsung ke lagu yang sedang diputar.
- **Mode acak & ulang** (off / semua / satu lagu) yang tersimpan antar sesi.
- **Update di dalam aplikasi** wajib/opsional + verifikasi sha256.
- Tema gelap Material 3, beranda bergaya grid dengan kartu sorotan.

## Arsitektur

```text
Flutter app  ──HTTPS──▶  API (Rust · axum)  ──SQL──▶  PostgreSQL
     │                        │
     │                        ├─ berkas audio & cover di disk
     │                        └─ URL bertanda tangan berumur pendek
     └── tidak ada kredensial database di aplikasi
```

- **Aplikasi** (Flutter) hanya berbicara dengan API: tidak ada kredensial database,
  tidak ada akses tabel langsung. Token disimpan di penyimpanan aman perangkat.
- **API** menangani autentikasi, katalog, playlist, media, dan rilis aplikasi.
- **Media** disajikan lewat URL bertanda tangan yang kedaluwarsa, mendukung HTTP Range
  untuk seek.
- **Database** dibuat lewat skrip SQL di `db/` (tabel, RLS terkunci, data contoh).

## Struktur repositori

```text
lib/          aplikasi Flutter (screens, widgets, providers, services, core)
android/      konfigurasi Android (manifest, installer APK, izin notifikasi)
backend/      API Rust (axum + sqlx), panel admin statis, contoh .env
db/           skrip SQL: skema + seed lagu
deploy/       unit systemd, skrip deploy, skrip migrasi database
assets/       ikon dan aset aplikasi
```

## Menjalankan backend

```bash
cd backend
cp .env.example .env         # isi DATABASE_URL, JWT_SECRET, ADMIN_TOKEN
cargo build --release
./target/release/sonabits-api
```

Variabel penting (lihat `backend/.env.example` untuk daftar lengkap):

| Variabel | Keterangan |
|---|---|
| `DATABASE_URL` | connection string PostgreSQL |
| `JWT_SECRET` | minimal 32 karakter acak |
| `ADMIN_TOKEN` | minimal 24 karakter, untuk panel unggah |
| `PUBLIC_BASE_URL` | URL publik API |
| `MEDIA_DIR`, `RELEASES_DIR` | lokasi berkas audio/cover dan APK rilis |
| `ACCESS_TTL_SECS`, `REFRESH_TTL_SECS`, `MEDIA_TTL_SECS` | masa berlaku token |

### Database

Jalankan berurutan di SQL editor PostgreSQL:

1. `db/sonabits_supabase_setup.sql` — skema, RLS, seed awal.
2. `db/extra_songs.sql`, `db/extra_songs_2.sql`, `db/extra_songs_3.sql`, `db/extra_songs_4.sql` — tambahan lagu.

## Build aplikasi

```bash
flutter pub get
flutter build apk --release --target-platform android-arm64 \
  --dart-define=APP_VERSION_NAME=1.0.17 --dart-define=APP_VERSION_CODE=18
```

Output: `build/app/outputs/flutter-apk/app-release.apk`.
`APP_VERSION_NAME`/`APP_VERSION_CODE` harus sama dengan `version:` di `pubspec.yaml`.

## Rilis aplikasi

1. Naikkan `version:` di `pubspec.yaml` dan nilai bawaan di `lib/core/app_config.dart`.
2. Build APK seperti di atas.
3. Unggah ke server rilis (panel admin) supaya fitur update di dalam aplikasi bekerja.
4. Buat rilis GitHub dengan tag versi (mis. `1.0.17`), lampirkan APK, dan tulis catatan
   perubahan singkat (bullet per perubahan).

## Ringkasan API

| Method | Endpoint | Auth |
|---|---|---|
| POST | `/api/v1/auth/register` · `/login` · `/refresh` · `/logout` | – |
| GET | `/api/v1/songs`, `/api/v1/songs/{id}`, `/api/v1/songs/artist/{nama}` | – |
| GET | `/api/v1/playlists`, `/api/v1/playlists/public` | – / token |
| POST | `/api/v1/playlists` (+ tambah/hapus lagu) | token |
| GET | `/api/v1/media/{stream\|stream_low\|cover}/{id}?t=…` | tanda tangan |
| GET | `/api/v1/app/update?platform=android&version_code=` | – |
| POST | `/api/v1/admin/songs`, `/api/v1/admin/releases` | admin token |

## Keamanan

- Password di-hash Argon2id; aplikasi tidak menyimpan kredensial database.
- Access token berumur pendek + refresh token yang dirotasi dengan deteksi pemakaian ulang.
- Pembatasan percobaan login (lockout) dan rate limit per IP.
- URL media bertanda tangan dan kedaluwarsa, jadi tidak bisa di-hotlink.
- Semua akses database hanya dari sisi server.

## Lisensi

MIT — lihat [LICENSE](LICENSE).

## Penulis

**Muhammad Zili** — [@muhammadzili](https://github.com/muhammadzili)
