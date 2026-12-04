-- Lagu tambahan Sonabits (hasil pipeline add_songs.py)
begin;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('62f730ec-5f23-58d5-81c2-51a1a598efe0', 'Evaluasi', 'Hindia', 'Menari Dengan Bayangan', 210,
        'evaluasi.mp3', 'evaluasi.low.mp3', 'evaluasi.jpg',
        $lrc$[00:02.77] Yang tak bisa terobati
[00:23.75] Biarlah
[00:27.92] Mengering sendiri
[00:32.20] Menghias tubuh dan
[00:35.06] Yang mengevaluasi
[00:41.81] Ragamu
[00:46.77] Hanya kau sendiri
[00:50.71] Mereka tak mampu
[00:52.66] Melewat yang telah kau lewati
[00:56.88] Tiap berganti hari
[00:58.79] Rintangan yang kau hadapi
[01:04.37] Masalah yang mengeruh
[01:09.00] Perasaan yang rapuh
[01:12.73] Ini belum separuhnya
[01:16.52] Biasa saja
[01:20.61] Kamu tak apa
[01:21.68] Yang selalu ingin ambil peran
[01:29.80] Hanya berlomba menjadi lebih
[01:37.45] Sedih dari dirimu
[01:41.55] Muak dikesampingkan
[01:43.65] Disamakan
[01:45.55] Hatimu terluka, sempurna
[01:51.58] Masalah yang mengeruh
[01:56.12] Perasaan yang rapuh
[01:59.82] Ini belum separuhnya
[02:03.33] Biasa saja
[02:05.88] Kamu tak apa
[02:07.93] Perjalanan yang jauh
[02:14.00] Kau bangun untuk bertaruh
[02:18.52] Hari belum selesai
[02:21.93] Biasa saja
[02:24.29] Kamu tak apa
[02:28.38] Bilas muka, gosok gigi, evaluasi
[02:33.05] Tidur sejenak menemui esok pagi
[02:37.89] Walau pedih 'ku bersamamu kali ini
[02:42.53] 'Ku masih ingin melihatmu esok hari
[02:47.47] Bilas muka, gosok gigi, evaluasi
[02:51.66] Tidur sejenak menemui esok pagi
[02:56.65] Walau pedih 'ku bersamamu kali ini
[03:00.93] 'Ku masih ingin melihatmu esok hari
[03:06.45] Bilas muka, gosok gigi, evaluasi
[03:10.74] Tidur sejenak menemui esok pagi
[03:15.20] Walau pedih 'ku bersamamu kali ini
[03:19.66] 'Ku masih ingin melihatmu esok hari
[03:24.03]$lrc$,
        array['Baskara Putra [Vocals]'], 5000181, '9a9720d88af80b4d9acd202f51251ea8787db34146b883211ebb650ee65d3fff', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('0d2a335d-359a-5e7a-802b-549912182103', 'Monokrom', 'Tulus', 'Monokrom', 219,
        'monokrom.mp3', 'monokrom.low.mp3', 'monokrom.jpg',
        $lrc$[00:26.26] Lembaran foto hitam-putih
[00:31.07] Aku coba ingat lagi warna bajumu kala itu
[00:37.09] Kali pertama di hidupku
[00:42.69] Manusia lain memelukku
[00:48.53] Lembaran foto hitam-putih
[00:53.02] Aku coba ingat lagi wangi rumah di sore itu
[00:58.79] Kue coklat, balon warna-warni
[01:03.98] Pesta hari ulang tahunku
[01:09.20] Di mana pun kalian berada
[01:14.60] Kukirimkan terima kasih
[01:19.46] Untuk warna dalam hidupku dan banyak kenangan indah
[01:29.53] Kau melukis aku
[01:37.56] Lembaran foto hitam-putih
[01:42.13] Kembali teringat malam, kuhitung-hitung bintang
[01:48.25] Saat mataku sulit tidur, mm-mm
[01:53.56] Suaramu buatku lelap, mm-mm
[02:01.49] Di mana pun kalian berada
[02:06.28] Kukirimkan terima kasih
[02:11.06] Untuk warna dalam hidupku dan banyak kenangan indah
[02:20.98] Kau melukis aku
[02:27.36] Kita tak pernah tahu
[02:31.13] Berapa lama kita diberi waktu
[02:38.22] Jika aku pergi lebih dulu, jangan lupakan aku
[02:46.25] Ini lagu untukmu, ungkapan terima kasihku
[02:59.64] Lembar monokrom hitam-putih
[03:03.99] Aku coba ingat warna demi warna di hidupku
[03:09.75] Tak akan ku mengenal cinta
[03:14.10] Bila bukan kar'na hati baikmu
[03:21.23]$lrc$,
        array['Tulus [Vocals]'], 5238709, '184387e3f90954049d987b119172f7fd05ec5e614770106d037e6717e21b37d0', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('5338ac06-b2c3-5815-b2a3-9b0cc69fd71b', 'Bertaut', 'Nadin Amizah', 'Selamat Ulang Tahun', 316,
        'bertaut.mp3', 'bertaut.low.mp3', 'bertaut.jpg',
        $lrc$[00:21.38] Bun, hidup berjalan seperti bajingan
[00:29.45] 
[00:31.80] Seperti landak yang tak punya teman
[00:39.43] 
[00:42.44] Ia menggonggong bak suara hujan
[00:52.50] Dan kau pangeranku, mengambil peran
[01:00.55] 
[01:04.07] Bun, kalau saat hancur ku disayang
[01:12.14] 
[01:14.27] Apalagi saat ku jadi juara
[01:25.07] Saat tak tahu arah kau di sana
[01:35.87] Menjadi gagah saat ku tak bisa
[01:46.03] Sedikit kujelaskan tentangku dan kamu
[01:51.60] Agar seisi dunia tahu
[01:57.13] Keras kepalaku sama denganmu
[02:02.30] Caraku marah, caraku tersenyum
[02:07.72] Seperti detak jantung yang bertaut
[02:13.03] Nyawaku nyala karena denganmu
[02:18.35] Aku masih ada sampai di sini
[02:23.75] Melihatmu kuat setengah mati
[02:29.11] Seperti detak jantung yang bertaut
[02:34.36] Nyawaku nyala karena denganmu
[02:39.96] 
[02:50.78] Bun, aku masih tak mengerti banyak hal
[02:59.13] 
[03:01.16] Semuanya berenang di kepala
[03:08.29] 
[03:11.69] Dan kau dan semua yang kau tahu tentangnya
[03:22.57] Menjadi jawab saat ku bertanya
[03:32.75] Sedikit kujelaskan tentangku dan kamu
[03:38.48] Agar seisi dunia tahu
[03:43.74] Keras kepalaku sama denganmu
[03:48.92] Caraku marah, caraku tersenyum
[03:54.42] Seperti detak jantung yang bertaut
[03:59.78] Nyawaku nyala karena denganmu
[04:05.17] Aku masih ada sampai di sini
[04:10.34] Melihatmu kuat setengah mati
[04:15.76] Seperti detak jantung yang bertaut
[04:21.15] Nyawaku nyala karena denganmu
[04:26.44] Semoga lama hidupmu di sini
[04:31.61] Melihatku berjuang sampai akhir
[04:37.16] Seperti detak jantung yang bertaut
[04:42.42] Nyawaku nyala karena denganmu
[04:47.57]$lrc$,
        array['Nadin Amizah [Vocals]'], 7404232, 'e65403f61d16ecb652b1a32ec640e403bdcc72cb331c8e15de9aa6dd7b3908b5', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('930e3740-7bc9-56eb-aa41-eb7ef9d68e47', 'Dan', 'Sheila On 7', '07 Des', 284,
        'dan-sheila.mp3', 'dan-sheila.low.mp3', 'dan-sheila.jpg',
        $lrc$[00:17.87] Dan...
[00:20.10] Dan bila esok datang kembali
[00:27.21] Seperti sedia kala
[00:29.72] Di mana kau bisa bercanda
[00:33.03] Dan...
[00:35.42] Perlahan kau pun lupakan aku
[00:38.91] 
[00:41.91] Mimpi burukmu
[00:45.19] Di mana telah kutancapkan duri tajam
[00:49.86] Kau pun menangis, menangis sedih
[00:57.06] Maafkan aku
[01:02.55] Dan...
[01:05.21] Bukan maksudku, bukan inginku
[01:11.57] Melukaimu
[01:15.02] Sadarkah kau di sini ku pun terluka
[01:20.72] Melupakanmu, menepikanmu
[01:28.85] Maafkan aku
[01:32.45] Lupakanlah saja diriku
[01:36.51] Bila itu bisa membuatmu
[01:39.96] Kembali bersinar dan berpijar
[01:43.28] Seperti dulu kala
[01:47.74] Caci-maki saja diriku
[01:51.27] Bila itu bisa membuatmu
[01:55.36] Kembali bersinar dan berpijar
[01:58.99] Seperti dulu kala
[02:08.77] 
[02:12.23] Dan...
[02:14.96] Bukan maksudku, bukan inginku
[02:21.98] Melukaimu
[02:24.36] Sadarkah kau di sini 'ku pun terluka
[02:29.66] Melupakanmu, menepikanmu
[02:37.70] Maafkan aku
[02:41.18] Lupakanlah saja diriku
[02:45.04] Bila itu bisa membuatmu
[02:49.00] Kembali bersinar dan berpijar
[02:52.18] Seperti dulu kala
[02:56.45] Caci-maki saja diriku
[03:00.73] Bila itu bisa membuatmu
[03:04.40] Kembali bersinar dan berpijar
[03:07.66] Seperti dulu kala
[03:14.48] 
[03:42.61] Lupakanlah saja diriku
[03:46.37] Bila itu bisa membuatmu
[03:50.22] Kembali bersinar dan berpijar
[03:53.86] Seperti dulu kala
[03:58.28] Caci-maki saja diriku
[04:02.20] Bila itu bisa membuatmu
[04:06.37] Kembali bersinar dan berpijar
[04:09.31] Seperti dulu kala
[04:14.84] Wo-ho, wo-ho,wo-oo
[04:21.54]$lrc$,
        array['Akhmad Fadil [Vocals]', 'Eross Candra [Guitar]'], 6384243, '8d9cb3b9a9fa9a71ea74c123d7d3ced868f4b3154a1ab74f9e92f5ae65b334f8', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('53dcb4be-0d78-57d0-9ac2-8b68582cbc99', 'Kangen', 'Dewa 19', 'Kerajaan Cinta', 301,
        'kangen.mp3', 'kangen.low.mp3', 'kangen.jpg',
        $lrc$[00:14.84] Kuterima suratmu, telah kubaca dan aku mengerti
[00:22.18] Betapa merindunya dirimu akan hadirnya diriku
[00:29.62] Di dalam hari-harimu, bersama lagi
[00:38.05] Kau tanyakan padaku, "Kapan aku akan kembali lagi?"
[00:45.56] Katamu kau tak kuasa melawan gejolak di dalam dada
[00:53.21] Yang membara menahan rasa pertemuan kita nanti
[01:02.25] Saat bersama dirimu
[01:06.75] Semua kata rindumu semakin membuatku tak berdaya
[01:14.53] Menahan rasa ingin jumpa
[01:19.49] Percayalah padaku aku pun rindu kamu, ku akan pulang
[01:27.34] Melepas semua kerinduan yang terpendam
[01:41.38] 
[01:54.69] Kau tuliskan padaku kata cinta yang manis dalam suratmu
[02:00.82] Kau katakan padaku saat ini kuingin hangat pelukmu
[02:08.65] Dan belai lembut kasihmu
[02:12.28] Takkan kulupa selamanya saat kau ada di sisiku
[02:22.15] Semua kata rindumu semakin membuatku tak berdaya
[02:29.73] Menahan rasa ingin jumpa
[02:34.34] Percayalah padaku aku pun rindu kamu, ku akan pulang
[02:42.48] Melepas semua kerinduan yang terpendam
[02:52.95] Jangan katakan cinta menambah beban rasa
[03:00.15] Sudah simpan saja sedihmu itu
[03:05.97] Ku akan datang oh...
[03:14.50] 
[03:46.02] Semua kata rindumu semakin membuatku tak berdaya
[03:54.01] Menahan rasa ingin jumpa
[03:58.71] Percayalah padaku aku pun rindu kamu, ku akan pulang
[04:06.74] Melepas semua kerinduan yang terpendam
[04:20.36] Semua kata rindumu semakin membuatku tak berdaya
[04:28.32] Menahan rasa ingin jumpa
[04:32.72] Percayalah padaku aku pun rindu kamu, ku akan pulang
[04:40.83] Melepas semua kerinduan yang terpendam
[04:49.67]$lrc$,
        array['Once Mekel [Vocals]', 'Dhani Ahmad [Guitar]'], 7232516, '4e4d70bb4ccf554ddeb25cf2d522a204a4fb4e770641334d29eade4334fd2009', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('d04bddd6-fbf1-520f-ae86-1b9c18eae079', 'Zona Nyaman', 'Fourtwnty', 'Filosofi Kopi 2', 260,
        'zona-nyaman.mp3', 'zona-nyaman.low.mp3', 'zona-nyaman.jpg',
        $lrc$[00:32.16] Pagi ke pagi, ku terjebak di dalam ambisi
[00:37.90] 
[00:40.16] Seperti orang-orang berdasi yang gila materi
[00:47.94] Rasa bosan membukakan jalan mencari peran
[00:56.31] Keluarlah dari zona nyaman
[01:03.67] Sembilu yang dulu
[01:07.61] Biarlah berlalu
[01:12.22] Bekerja bersama hati
[01:15.85] Kita ini insan, bukan seekor sapi
[01:19.94] Sembilu yang dulu
[01:23.81] Biarlah membiru
[01:28.25] Berkarya bersama hati
[01:32.59] 
[01:40.38] Waktu ke waktu, perlahan kurakit egoku
[01:48.23] Merangkul orang-orang yang mulai sejiwa denganku
[01:56.16] Ke-BM-an membukakan jalan mencari teman
[02:04.25] Bergeraklah dari zona nyaman
[02:11.89] Sembilu yang dulu
[02:15.92] Biarlah berlalu
[02:20.17] Bekerja bersama hati
[02:23.97] Kita ini insan, bukan seekor sapi
[02:28.05] Sembilu yang dulu
[02:31.86] Biarlah membiru
[02:36.11] Berkarya bersama hati
[02:41.37] 
[02:44.17] (Diam dan mati)
[02:48.13] (Milik dia yang tak bisa berdiri, berdiri)
[03:00.00] (Diam dan mati)
[03:04.27] (Milik dia yang tak bisa berdiri)
[03:12.15] (Berdiri di kakinya sendiri)
[03:16.12] Sembilu yang dulu
[03:19.90] Biarlah berlalu
[03:24.45] Bekerja bersama hati
[03:27.91] Kita ini insan, bukan seekor sapi
[03:31.87] Sembilu yang dulu
[03:35.71] Biarlah membiru
[03:40.36] Berkarya bersama hati
[03:43.88] Kita ini insan, bukan seekor sapi
[03:47.89] Tanamkan pesanku
[03:51.97] Agar tak keliru
[03:56.30] Bekerja bersama hati
[03:59.56]$lrc$,
        array['Ari Lesmana [Vocals]'], 6286470, '5e65545c8b2402a36b63317e04babf574c04f460428b21428c12804bf7294cce', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('85de59b3-d9f6-57f9-b00d-d3a5a18ecb02', 'Akad', 'Payung Teduh', 'Ruang Tunggu', 256,
        'akad.mp3', 'akad.low.mp3', 'akad.jpg',
        $lrc$[00:11.82] Betapa bahagianya hatiku
[00:15.53] Saat ku duduk berdua denganmu
[00:18.78] 
[00:21.88] Berjalan bersamamu
[00:24.60] 
[00:27.35] Menarilah denganku
[00:32.64] Namun, bila hari ini adalah yang terakhir
[00:37.20] Namun, ku tetap bahagia
[00:39.90] 
[00:43.19] Selalu kusyukuri
[00:45.94] 
[00:48.32] Begitulah adanya
[00:53.78] Namun, bila kau ingin sendiri
[00:58.75] Cepat, cepatlah sampaikan kepadaku
[01:03.12] Agar ku tak berharap
[01:08.11] Dan buat kau bersedih
[01:14.33] Bila nanti saatnya t'lah tiba
[01:19.49] Ku ingin kau menjadi istriku
[01:24.97] Berjalan bersamamu dalam terik dan hujan
[01:30.05] Berlarian ke sana, kemari, dan tertawa
[01:35.34] Namun, bila saat berpisah t'lah tiba
[01:40.51] Izinkan ku menjaga dirimu
[01:45.75] Berdua menikmati pelukan di ujung waktu
[01:51.20] Sudilah kau temani diriku
[01:55.74] 
[02:46.78] Namun, bila kau ingin sendiri
[02:51.56] Cepat, cepatlah sampaikan kepadaku
[02:56.08] Agar ku tak berharap
[03:00.94] Dan buat kau bersedih
[03:07.48] Bila nanti saatnya t'lah tiba
[03:12.52] Ku ingin kau menjadi istriku
[03:17.85] Berjalan bersamamu dalam terik dan hujan
[03:23.06] Berlarian ke sana, kemari, dan tertawa
[03:28.11] Namun, bila saat berpisah t'lah tiba
[03:33.65] Izinkan ku menjaga dirimu
[03:38.85] Berdua menikmati pelukan di ujung waktu
[03:43.93] Sudilah kau temani diriku
[03:49.58] Sudilah kau menjadi temanku
[03:54.74] Sudilah kau menjadi
[03:59.79] Istriku
[04:04.12]$lrc$,
        array['Mohammad Istiqamah Djamad [Vocals]'], 6357590, '599c775e4b390e904a2cb1b46efd4e659e8a773d404adf28f7b13719c4b86790', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('2dda7595-9478-5398-b38b-10b467fb4f6e', 'Gala Bunga Matahari', 'Sal Priadi', 'MARKERS AND SUCH PENS FLASHDISKS', 327,
        'gala-bunga-matahari.mp3', 'gala-bunga-matahari.low.mp3', 'gala-bunga-matahari.jpg',
        $lrc$[00:01.89] Mungkinkah
[00:03.74] Mungkinkah
[00:05.89] Mungkinkah
[00:08.23] Kau mampir hari ini
[00:12.49] Bila tidak mirip kau jadilah bunga matahari
[00:22.52] Yang tiba-tiba mekar di taman
[00:27.06] Meski bicara dengan bahasa tumbuhan
[00:31.76] Ceritakan padaku
[00:36.56] Bagaimana tempat tinggalmu yang baru
[00:43.62] Adakah sungai sungai itu benar benar
[00:48.15] Dilintasi dengan air susu
[00:55.14] Juga badanmu tak sakit sakit lagi
[00:59.82] Kau dan orang orang di sana muda lagi
[01:04.84] Semua pertanyaan
[01:06.90] Temukan jawaban
[01:09.30] Hati yang gembira sering kau tertawa
[01:14.12] Benarkah orang bilang ia memang suka bercanda
[01:23.12] Mungkinkah
[01:25.24] Mungkinkah
[01:27.39] Mungkinkah
[01:29.48] Kau mampir hari ini
[01:33.77] Bila tidak mirip kau jadilah bunga matahari
[01:43.85] Yang tiba-tiba mekar di taman
[01:48.60] Meski bicara dengan bahasa tumbuhan
[01:53.13] Kan ku ceritakan padamu
[01:58.04] Bagaimana hidupku tanpamu
[02:07.36] Kangennya masih ada disetiap waktu
[02:12.19] Kadang aku menangis bila aku perlu
[02:16.68] Tapi aku sekarang sudah lebih lucu
[02:21.31] Jadilah menyenangkan seperti katamu
[02:26.20] Jalani hidup dengan penuh suka cita
[02:30.97] Dan percaya kau ada dihatiku selamanya
[02:39.94] Mungkinkah
[02:42.19] Mungkinkah
[02:44.59] Mungkinkah
[02:46.33] Kau mampir hari ini
[02:50.30] Bila tidak mirip kau jadilah bunga matahari
[03:00.56] Mungkinkah
[03:02.99] Mungkinkah
[03:05.28] Mungkinkah
[03:07.19] Kau mampir hari ini
[03:11.65] Bila tidak sekarang janji kita pasti kan bertemu lagi
[03:22.21]$lrc$,
        array['Sal Priadi [Vocals]'], 6153034, '92492af44d045edd270e0b3f2f66380c1e0de00a673074e972e6425323431e1e', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('a8c76e8e-9435-5111-bc78-9ad416bfcf7d', 'Astaga Bercanda (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 264,
        'astaga-bercanda-remix.mp3', 'astaga-bercanda-remix.low.mp3', 'astaga-bercanda-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 6019153, '6fd401d1ec790c9ae33f08a6b93c52c214db422304a7dbc1d92bef861ccde67c', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('affb7d6b-47a9-50de-aa95-edc48ed611b4', 'Jauh Ko Pergi (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 248,
        'jauh-ko-pergi-remix.mp3', 'jauh-ko-pergi-remix.low.mp3', 'jauh-ko-pergi-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 5650433, '8f3a76f414e7e072beefd1c0efdfd261566aaa979741866cd990d8fa934b6803', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('8869fc2f-b262-5ccb-9cfa-7d5891aee33d', 'Kaka Sini Makin Gila (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 233,
        'kaka-sini-remix.mp3', 'kaka-sini-remix.low.mp3', 'kaka-sini-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 5253229, 'e96988b91e844802bef951192e7fcbe4f825e712e5ada3cbb0fa13727e1134e1', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

commit;