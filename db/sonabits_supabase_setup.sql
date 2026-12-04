-- ============================================================================
--  SONABITS — SUPABASE SQL EDITOR SETUP (v1)
--  Jalankan SELURUH file ini di Supabase Dashboard > SQL Editor > New query > Run.
--
--  Yang dibuat:
--    * 7 tabel inti (users, refresh token, songs, playlists, playlist songs,
--      app releases, audit/login log)
--    * RLS aktif + SEMUA akses anon/authenticated dicabut.
--      Artinya anon key TIDAK bisa baca/tulis apa pun langsung ke database.
--      Hanya backend Rust (service role / DB owner) yang bisa mengakses data.
--    * Seed 2 lagu: The 1975 - About You, Justin Bieber - That Should Be Me.
--
--  Setelah run: copy Project URL + anon key + service_role key (atau
--  Connection String / Session Pooler) dan kirim ke Zili.
-- ============================================================================

begin;

create extension if not exists pgcrypto;

-- ---------------------------------------------------------------------------
-- 1. USERS (auth milik backend sendiri, bukan Supabase Auth)
-- ---------------------------------------------------------------------------
create table if not exists public.sb_users (
    id              uuid primary key default gen_random_uuid(),
    email           text not null,
    username        text not null,
    password_hash   text not null,
    token_version   integer not null default 1,
    is_active       boolean not null default true,
    is_admin        boolean not null default false,
    created_at      timestamptz not null default now(),
    last_login_at   timestamptz,
    constraint sb_users_email_lower_chk check (email = lower(email)),
    constraint sb_users_email_len_chk   check (char_length(email) between 6 and 254),
    constraint sb_users_username_chk    check (char_length(username) between 3 and 24)
);

create unique index if not exists sb_users_email_uq
    on public.sb_users (email);
create unique index if not exists sb_users_username_uq
    on public.sb_users (lower(username));

comment on table public.sb_users is 'Akun Sonabits. Password disimpan sebagai Argon2id hash oleh backend.';

-- ---------------------------------------------------------------------------
-- 2. REFRESH TOKENS (opaque, di-hash SHA-256, rotasi + reuse detection)
-- ---------------------------------------------------------------------------
create table if not exists public.sb_refresh_tokens (
    id          uuid primary key default gen_random_uuid(),
    user_id     uuid not null references public.sb_users(id) on delete cascade,
    family      uuid not null,
    token_hash  bytea not null,
    user_agent  text,
    ip          inet,
    created_at  timestamptz not null default now(),
    expires_at  timestamptz not null,
    revoked_at  timestamptz,
    replaced_by uuid
);

create unique index if not exists sb_refresh_hash_uq
    on public.sb_refresh_tokens (token_hash);
create index if not exists sb_refresh_user_idx
    on public.sb_refresh_tokens (user_id, created_at desc);
create index if not exists sb_refresh_family_idx
    on public.sb_refresh_tokens (family);

-- ---------------------------------------------------------------------------
-- 3. SONGS (file audio ada di VPS, bukan di Supabase Storage)
-- ---------------------------------------------------------------------------
create table if not exists public.sb_songs (
    id             uuid primary key default gen_random_uuid(),
    title          text not null,
    artist         text not null,
    album          text,
    duration_sec   integer not null default 0 check (duration_sec >= 0),
    audio_path     text not null,
    audio_low_path text,
    cover_path     text,
    lyrics_lrc     text,
    credits        text[] not null default '{}',
    size_bytes     bigint,
    sha256         text,
    play_count     bigint not null default 0,
    is_active      boolean not null default true,
    created_at     timestamptz not null default now(),
    search         tsvector generated always as (
                       to_tsvector('simple', coalesce(title,'') || ' ' || coalesce(artist,'') || ' ' || coalesce(album,''))
                   ) stored
);

create index if not exists sb_songs_search_idx on public.sb_songs using gin (search);
create index if not exists sb_songs_artist_idx on public.sb_songs (lower(artist));
create index if not exists sb_songs_active_idx on public.sb_songs (is_active, created_at desc);

-- ---------------------------------------------------------------------------
-- 4. PLAYLISTS
-- ---------------------------------------------------------------------------
create table if not exists public.sb_playlists (
    id         uuid primary key default gen_random_uuid(),
    owner_id   uuid not null references public.sb_users(id) on delete cascade,
    name       text not null,
    is_public  boolean not null default false,
    created_at timestamptz not null default now(),
    updated_at timestamptz not null default now(),
    constraint sb_playlists_name_chk check (char_length(name) between 1 and 80)
);

create index if not exists sb_playlists_owner_idx on public.sb_playlists (owner_id, updated_at desc);
create index if not exists sb_playlists_public_idx on public.sb_playlists (is_public, created_at desc);

create table if not exists public.sb_playlist_songs (
    playlist_id uuid not null references public.sb_playlists(id) on delete cascade,
    song_id     uuid not null references public.sb_songs(id) on delete cascade,
    position    integer not null default 0,
    added_at    timestamptz not null default now(),
    primary key (playlist_id, song_id)
);

create index if not exists sb_playlist_songs_song_idx on public.sb_playlist_songs (song_id);

-- ---------------------------------------------------------------------------
-- 5. APP RELEASES (untuk fitur in-app update)
-- ---------------------------------------------------------------------------
create table if not exists public.sb_app_releases (
    id                        uuid primary key default gen_random_uuid(),
    platform                  text not null default 'android' check (platform in ('android')),
    version_name              text not null,
    version_code              integer not null check (version_code > 0),
    apk_path                  text not null,
    sha256                    text not null,
    size_bytes                bigint not null,
    changelog                 text[] not null default '{}',
    is_mandatory              boolean not null default false,
    min_supported_version_code integer not null default 0,
    is_active                 boolean not null default true,
    created_at                timestamptz not null default now(),
    unique (platform, version_code)
);

create index if not exists sb_releases_active_idx
    on public.sb_app_releases (platform, is_active, version_code desc);

-- ---------------------------------------------------------------------------
-- 6. LOGIN ATTEMPTS (lockout brute force) + 7. AUDIT LOG
-- ---------------------------------------------------------------------------
create table if not exists public.sb_login_attempts (
    id         bigserial primary key,
    email      text not null,
    ip         inet,
    ok         boolean not null,
    created_at timestamptz not null default now()
);

create index if not exists sb_login_email_idx on public.sb_login_attempts (email, created_at desc);
create index if not exists sb_login_ip_idx on public.sb_login_attempts (ip, created_at desc);

create table if not exists public.sb_audit_log (
    id         bigserial primary key,
    user_id    uuid,
    action     text not null,
    ip         inet,
    user_agent text,
    meta       jsonb not null default '{}'::jsonb,
    created_at timestamptz not null default now()
);

create index if not exists sb_audit_user_idx on public.sb_audit_log (user_id, created_at desc);

-- ---------------------------------------------------------------------------
-- 8. TRIGGER updated_at
-- ---------------------------------------------------------------------------
create or replace function public.sb_touch_updated_at()
returns trigger
language plpgsql
as $$
begin
    new.updated_at = now();
    return new;
end;
$$;

drop trigger if exists trg_sb_playlists_touch on public.sb_playlists;
create trigger trg_sb_playlists_touch
    before update on public.sb_playlists
    for each row execute function public.sb_touch_updated_at();

-- ---------------------------------------------------------------------------
-- 9. SECURITY LOCKDOWN — RLS ON, ANON/AUTHENTICATED = ZERO ACCESS
-- ---------------------------------------------------------------------------
alter table public.sb_users           enable row level security;
alter table public.sb_refresh_tokens  enable row level security;
alter table public.sb_songs           enable row level security;
alter table public.sb_playlists       enable row level security;
alter table public.sb_playlist_songs  enable row level security;
alter table public.sb_app_releases    enable row level security;
alter table public.sb_login_attempts  enable row level security;
alter table public.sb_audit_log       enable row level security;

-- Tidak ada policy sama sekali => default deny untuk semua role non-owner.
-- Backend memakai koneksi owner/service_role yang memang boleh bypass RLS.

do $$
begin
    if exists (select 1 from pg_roles where rolname = 'anon') then
        execute 'revoke all on all tables in schema public from anon';
        execute 'revoke all on all sequences in schema public from anon';
        execute 'revoke all on all functions in schema public from anon';
        execute 'alter default privileges in schema public revoke all on tables from anon';
        execute 'alter default privileges in schema public revoke all on sequences from anon';
        execute 'alter default privileges in schema public revoke all on functions from anon';
    end if;
    if exists (select 1 from pg_roles where rolname = 'authenticated') then
        execute 'revoke all on all tables in schema public from authenticated';
        execute 'revoke all on all sequences in schema public from authenticated';
        execute 'revoke all on all functions in schema public from authenticated';
        execute 'alter default privileges in schema public revoke all on tables from authenticated';
        execute 'alter default privileges in schema public revoke all on sequences from authenticated';
        execute 'alter default privileges in schema public revoke all on functions from authenticated';
    end if;
end $$;

-- ---------------------------------------------------------------------------
-- 10. SEED MUSIC
-- ---------------------------------------------------------------------------
insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values
    ('11111111-1111-4111-8111-111111111111',
     'About You', 'The 1975', 'Being Funny In A Foreign Language', 326,
     'about-you.mp3', 'about-you.low.mp3', 'about-you.jpg',
     $lrc$[00:44.67] I know a place
[00:54.53] It's somewhere I go when I need to remember your face
[01:04.00] We get married in our heads
[01:14.53] Something to do while we try to recall how we met
[01:24.00] Do you think I have forgotten?
[01:29.12] Do you think I have forgotten?
[01:34.13] Do you think I have forgotten
[01:39.24] About you?
[01:44.24] You and I (don't let go) were alive (don't let go)
[01:54.51] With nothing to do, I could lay and just look in your eyes
[02:04.66] Wait (don't let go) and pretend (don't let go)
[02:14.69] Hold on and hope that we'll find our way back in the end
[02:24.26] Do you think I have forgotten?
[02:29.20] Do you think I have forgotten?
[02:34.17] Do you think I have forgotten
[02:39.16] About you?
[02:44.18] Do you think I have forgotten?
[02:49.04] Do you think I have forgotten?
[02:54.12] Do you think I have forgotten
[02:59.12] About you?
[03:04.48] There was something 'bout you that now I can't remember
[03:09.67] It's the same damn thing that made my heart surrender
[03:14.44] And I miss you on a train, I miss you in the morning
[03:19.56] I never know what to think about
[03:23.55] I think about you (so don't let go)
[03:29.14] About you (so don't let go)
[03:34.20] Do you think I have forgotten
[03:39.16] About you? (Don't let go)
[03:44.21] About you
[03:49.17] About you
[03:54.13] Do you think I have forgotten
[03:59.28] About you? (Don't let go)
[04:01.91]$lrc$,
     array['Matty Healy [Vocals, Guitar]', 'George Daniel [Production, Drums]',
           'Jack Antonoff [Additional Production]', 'Adam Hann [Guitar]',
           'Ross MacDonald [Bass]', 'Polly Money [Vocals]'],
     7837764, 'a0d2d4d1ec8f18312ce9a62f6f0fe440bc8eede119b214f811f19181d1dc88de', true),
    ('22222222-2222-4222-8222-222222222222',
     'That Should Be Me', 'Justin Bieber', 'My World 2.0', 232,
     'that-should-be-me.mp3', 'that-should-be-me.low.mp3', 'that-should-be-me.jpg',
     $lrc$[00:14.19] Everybody's laughin' in my mind
[00:20.64] Rumours spreadin' 'bout this other guy
[00:26.80] Do you do what you did when you did with me?
[00:30.71] Does he love you the way I can?
[00:33.59] Did you forget all the plans that you made with me?
[00:37.21] 'Cause, baby, I didn't
[00:40.72] That should be me, holdin' your hand
[00:43.70] That should be me, makin' you laugh
[00:47.33] That should be me, this is so sad
[00:50.55] That should be me, that should be me
[00:54.00] That should be me, feelin' your kiss
[00:57.52] That should be me, buyin' you gifts
[01:01.22] This is so wrong, I can't go on
[01:04.15] 'Til you believe that that should be me
[01:11.32] That should be me
[01:15.06] You said, you needed a little time from my mistakes
[01:20.24] 
[01:22.80] It's funny how you used that time to have me replaced
[01:28.49] Did you think that I wouldn't see you out at the movies?
[01:32.75] What you doin' to me?
[01:34.58] You're taking him where we used to go
[01:37.19] Now if you're trying to break my heart
[01:39.65] It's workin', 'cause you know that
[01:42.54] That should be me, holdin' your hand
[01:45.74] That should be me, makin' you laugh
[01:49.14] That should be me, this is so sad
[01:52.64] That should be me, that should be me
[01:55.88] That should be me, feelin' your kiss
[01:59.34] That should be me, buyin' you gifts
[02:03.01] This is so wrong, I can't go on
[02:06.47] 'Til you believe that that should be me
[02:11.12] I need to know should I fight for love
[02:16.12] Or disarm, it's getting harder to shield
[02:22.04] This pain in my heart
[02:28.62] 
[02:30.86] Oh, that should be me, holdin' your hand
[02:35.47] That should be me, makin' you laugh
[02:38.69] That should be me, this is so sad
[02:42.08] That should be me, that should be me
[02:45.72] That should be me, feelin' your kiss
[02:49.22] That should be me, buyin' you gifts
[02:52.48] This is so wrong, I can't go on
[02:55.88] 'Til you believe that that should be me
[03:02.60] Holding your hand (that should be me)
[03:07.30] The one making you laugh, oh baby, oh
[03:12.06] That should be me, yeah
[03:16.43] That should be me, giving you flowers
[03:19.16] That should be me, talking for hours
[03:23.72] That should be me, that should be me (that should be me)
[03:28.95] Never should have let you go
[03:31.05] I never should have let you go, oh, oh (that should be me)
[03:34.98] Never should have let you go, ooh
[03:38.67] Woah, (that should be me)
[03:41.66] Never should have let you go (yeah, yeah, yeah)
[03:45.77] I never should have let you go, oh
[03:46.07]$lrc$,
     array['Justin Bieber [Vocals]', 'Nasri Atweh [Writer, Production]',
           'Adam Messinger [Writer, Production]', 'Luke Boyd [Writer]'],
     5506459, '699eaf431fe2686ae26862b2187b82b85444e341d7644143ea14054d46e7cd3a', true)
on conflict (id) do update set
    title = excluded.title,
    artist = excluded.artist,
    album = excluded.album,
    duration_sec = excluded.duration_sec,
    audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path,
    cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc,
    credits = excluded.credits,
    size_bytes = excluded.size_bytes,
    sha256 = excluded.sha256,
    is_active = excluded.is_active;

commit;

-- Cek cepat (harus 2 baris, dan anon key tidak akan bisa select ini):
select id, title, artist, duration_sec
from public.sb_songs
order by artist, title;
