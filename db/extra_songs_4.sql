-- Lagu tambahan Sonabits (hasil pipeline add_songs.py)
begin;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('68557723-b963-5d78-9965-7ea78c9672b6', 'Rumah ke Rumah', 'Hindia', 'Menari Dengan Bayangan', 277,
        'rumah-ke-rumah.mp3', 'rumah-ke-rumah.low.mp3', 'rumah-ke-rumah.jpg',
        $lrc$[00:10.17] Menyesal, tak kusampaikan
[00:13.81] Cinta monyetku ke Kanya dan Rebecca
[00:17.87] Apa kabar kalian di sana?
[00:21.98] Semoga hidup baik-baik saja
[00:26.19] Tak belajar, terkena getahnya
[00:30.17] Saat bersama Thanya dan Saphira
[00:34.20] Kupercaya mungkin bukan jalannya
[00:38.43] Namun kalian banyak salah juga
[00:42.41] Jika dahulu ku tak cepat berubah
[00:46.71] Ini maafku untukmu, Sharfina
[00:50.88] Segala doa yang baik adanya
[00:55.00] Untukmu dan mimpimu yang mulia
[00:59.75] Pindah berkala, rumah ke rumah
[01:03.95] Berharap bisa berujung indah
[01:08.15] Walau akhirnya harus berpisah
[01:12.15] Terima kasih karena ku tak mudah
[01:16.28] Pindah berkala, rumah ke rumah
[01:20.22] Berharap bisa berujung indah
[01:24.42] Walau akhirnya harus berpisah
[01:28.63] Terima kasih karena ku tak mudah
[01:33.54] 
[01:40.78] Maaf jika kusering buat susah
[01:44.63] Indisya, Panda, Anggra, Caca, Sismita
[01:48.80] Perempuan terkuat dalam hidupku
[01:52.82] Terjanglah apa pun yang kalian tuju
[01:57.03] Kau datang saat gelapku merekah
[02:01.28] Seluruh hatiku untukmu, Meidiana
[02:05.37] Kau pantas dapatkan yang baik di dunia
[02:09.16] Semoga kita bertahan lama
[02:14.19] Pindah berkala, rumah ke rumah
[02:18.33] Mengambil pelajaran jika berpisah
[02:22.37] Jikalau suatu saat berujung indah
[02:26.47] Catat nama kita dalam sejarah
[02:30.65] Pindah berkala, rumah ke rumah
[02:34.93] Mengambil pelajaran jika berpisah
[02:39.05] Jikalau suatu saat berujung indah
[02:43.04] Catat nama kita dalam sejarah
[02:47.20] Letih mengembara, rumah ke rumah
[02:51.36] Kadang kulupa akanmu, Amalia
[02:55.57] Siap sedia tiap kubercerita
[02:59.61] Kuberuntung jadi anakmu, Bunda
[03:04.34] 
[03:20.28] Pindah berkala, rumah ke rumah
[03:24.55] Selalu pada dirimu aku berserah
[03:28.51] Jika aku disebut dalam sejarah
[03:32.73] Mereka takkan lupa karena siapa
[03:36.81] Pindah berkala, rumah ke rumah
[03:41.17] Selalu pada dirimu aku berserah
[03:45.29] Jika aku disebut dalam sejarah
[03:49.49] Mereka takkan lupa karena siapa
[03:51.99]$lrc$,
        '{}', 6639269, '5a71cc89e1b642d652419138d251469f1cdad95416ebb9cd93962500b27efaab', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('5864205e-b912-5347-ae86-46a4761d155a', 'Pamit', 'Tulus', 'Manusia', 234,
        'pamit.mp3', 'pamit.low.mp3', 'pamit.jpg',
        $lrc$[00:25.26] Tubuh saling bersandar
[00:28.34] Ke arah mata angin berbeda
[00:35.07] Kau menunggu datangnya malam
[00:38.51] Saat ku menanti fajar

[00:44.28] Sudah coba berbagai cara
[00:48.18] Agar kita tetap bersama
[00:53.91] Yang tersisa dari kisah ini
[00:57.63] Hanya kau takut ku hilang

[01:03.32] Perdebatan apa pun menuju kata pisah
[01:09.99] Jangan paksakan genggamanmu

[01:16.47] Izinkan aku pergi dulu
[01:21.35] Yang berubah hanya tak lagi ku milikmu
[01:29.42] Kau masih bisa melihatku
[01:33.91] Kau harus percaya, ku tetap teman baikmu, oh-wo-uh

[01:54.60] Sudah coba berbagai cara
[01:58.66] Agar kita tetap bersama
[02:04.31] Yang tersisa dari kisah ini
[02:07.99] Hanya kau takut ku hilang

[02:13.50] Perdebatan apa pun menuju kata pisah
[02:20.46] Jangan paksakan genggamanmu

[02:25.51] Uh-uh-uh-uh
[02:31.47] Yang berubah hanya tak lagi ku milikmu
[02:38.47] Uh-uh-uh-uh
[02:44.22] Kau harus percaya, ku tetap teman baikmu

[02:52.47] Izinkan aku pergi dulu
[02:56.90] Yang berubah hanya tak lagi ku milikmu
[03:05.18] Kau masih bisa melihatku
[03:09.75] Kau harus percaya, ku tetap teman baikmu

[03:16.15] Oh-wo-uh-uh
[03:22.99] Oh-ha-ah, oh-wo-oh
[03:30.71] Ah-ah-ah, ah-hu-uh-uh
[03:43.47]$lrc$,
        '{}', 5244944, 'c1cc89cae52ac8fc7a2b6cc042c2476f3ca54338c7c0aabe6f57f21c393547e0', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('f6285136-c285-50a9-9541-38ed0dee4735', 'Kata Mereka Ini Berlebihan', 'Bernadya', 'Sialnya, Hidup Harus Tetap Berjalan', 191,
        'kata-mereka-ini-berlebihan.mp3', 'kata-mereka-ini-berlebihan.low.mp3', 'kata-mereka-ini-berlebihan.jpg',
        $lrc$[00:00.96] Ku tak pernah ikat rambutku lagi semenjak kau bilang
[00:06.18] Rambutku indah bila terurai panjang
[00:11.97] Baju hitamku tak pernah kusentuh lagi sejak hari itu
[00:19.02] Kau bilang warna gelap membosankan
[00:24.22] Kubaca sampai tuntas semua buku yang paling kau suka
[00:30.67] Mungkin suatu saat kau anggap ku cerdas
[00:36.66] Tak kuhiraukan kata mereka ini berlebihan
[00:42.74] Untukmu apapun akan kulakukan
[00:48.26] Ingin sempurna di matamu
[00:54.61] Hanya itu yang aku mau
[01:00.76] Namun tampaknya sempurna tak cukup
[01:06.88] Bagimu
[01:15.56] Sebelas ribu kilometer kutempuh sendirian
[01:21.25] Bawa pelukku yang ternyata tak kau rindukan
[01:27.03] Tiga enam ribu kaki di atas laut kutahan
[01:33.04] Kau tahu benar ku takut ketinggian
[01:39.20] Ingin sempurna di matamu
[01:45.38] Hanya itu yang aku mau
[01:51.84] Namun tampaknya sempurna tak cukup
[01:57.89] Bila ternyata aku bukan yang kau perlu
[02:03.93] Kubatalkan setiap janji
[02:10.08] Hanya karena takut tiba-tiba kau butuh aku di sisimu
[02:18.91] Ingin sempurna di matamu
[02:24.86] Hanya itu yang aku mau
[02:30.76] Namun tampaknya sempurna tak cukup
[02:36.86] Bagimu, oh-oh
[02:41.93] Ingin sempurna di matamu
[02:49.05] Ingin kau lihat aku lebih jauh
[02:54.73] Ingin kau tahu
[03:00.62] Tiada yang sayangimu lebih dari aku
[03:05.74]$lrc$,
        '{}', 4226553, '23f4bbb21c2499eec0d2d80aa2940004888b8016c8da3844581f724b46eed367', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('c15aa0fd-281c-5ebc-b81f-6db21795fc23', 'Bawa Dia Kembali', 'Mahalini', 'Mahalini', 252,
        'bawa-dia-kembali.mp3', 'bawa-dia-kembali.low.mp3', 'bawa-dia-kembali.jpg',
        $lrc$[00:10.52] Malam ini, aku menanti
[00:16.63] Kedatanganmu, mengisi sepiku
[00:18.90] 
[00:21.73] Lama terasa waktu bergulir
[00:28.38] Kar'na dirimu tak bersamaku
[00:38.45] Oh, Tuhan, tolonglah, bawa dia kembali
[00:45.59] Bersamaku di sini, menjagaku selalu
[00:53.14] Dengarlah doaku yang tak pernah meminta
[00:59.29] Bawa dia kembali bersama walau hanya sesaat
[01:11.28] 
[01:13.67] Masih terasa hembus nafasmu
[01:21.28] Saat ku gundah, kaulipur laraku
[01:29.38] Kini terasa semakin dalam
[01:35.00] Rasa rinduku pada dirimu
[01:41.83] Oh, Tuhan, tolonglah, bawa dia kembali
[01:49.77] Bersamaku di sini, menjagaku selalu
[01:55.26] Dengarlah doaku yang tak pernah meminta
[02:02.66] Bawa dia kembali bersama walau hanya sesaat
[02:13.36] 
[02:18.41] Oh, Tuhan, tolonglah, bawa dia kembali
[02:26.60] 
[02:31.94] Bersamaku di sini menjagaku selalu
[02:42.82] Dengarlah doaku yang tak pernah meminta
[02:45.41] 
[02:58.37] Bawa dia kembali bersama walau hanya sesaat
[03:02.61] (Oh, Tuhan, tolonglah, bawa dia kembali) bawa dia kembali
[03:09.45] (Bersamaku di sini, menjagaku selalu)
[03:13.98] Dengarlah doaku yang tak pernah meminta
[03:20.53] Bawa dia kembali bersama walau hanya sesaat (walau hanya sesaat)
[03:29.79] Walau hanya sesaat
[03:34.25] Walau hanya sesaat
[03:34.74]$lrc$,
        '{}', 5813628, 'c91c4d056f86f3b42ec5e5e466c0eaeb3e73cb9c6aef28d37511fd0dae221ebc', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('cbd214b4-a36f-54b6-96e9-5239545d6191', 'Melompat Lebih Tinggi', 'Sheila On 7', '07 Des', 198,
        'melompat-lebih-tinggi.mp3', 'melompat-lebih-tinggi.low.mp3', 'melompat-lebih-tinggi.jpg',
        $lrc$[00:07.67] Kita berlari dan terus 'kan bernyanyi
[00:12.62] Kita buka lebar pelukan mentari
[00:16.02] 
[00:18.13] Bila ku terjatuh nanti
[00:20.93] Kau siap mengangkat aku lebih tinggi
[00:27.08] Uh, uh, uh
[00:31.76] 
[00:34.96] Seperti pedih yang telah kita bagi
[00:40.59] Layaknya luka yang telah terobati
[00:46.04] Bila kita jatuh nanti
[00:49.09] Kita siap 'tuk melompat lebih tinggi
[00:54.97] Bersama kita bagai hutan dan hujan
[01:00.48] Aku ada kar'na kau telah tercipta, ha-ah
[01:08.98] Kupetik bintang untuk kau simpan
[01:15.30] Cahayanya tenang, berikan kau perlindungan
[01:19.83] Sebagai pengingat teman
[01:22.77] Juga s'bagai jawaban semua tantangan
[01:28.33] 
[01:31.06] Kupetik bintang untuk kau simpan
[01:36.56] Cahayanya tenang, berikan kau perlindungan
[01:42.11] Sebagai pengingat teman
[01:45.34] Juga s'bagai jawaban semua tantangan
[01:50.39] 
[02:22.83] Sebelum waktu memisahkan detikku, detikmu
[02:26.18] Sebelum dewasa, menua memisahkan kita
[02:28.62] Degupan jantung kita akan s'lalu seirama
[02:31.35] Bila kau rindu aku
[02:32.18] Kupetik bintang untuk kau simpan
[02:37.93] Cahayanya tenang, berikan kau perlindungan
[02:43.49] Sebagai pengingat teman
[02:46.55] Juga s'bagai jawaban semua tantangan
[02:54.96] Kupetik bintang untuk kau simpan
[03:03.01] Cahayanya tenang, berikan kau perlindungan
[03:05.78] Sebagai pengingat teman
[03:08.57] Juga s'bagai jawaban semua tantangan
[03:11.62]$lrc$,
        '{}', 4672587, 'f63fa2b99b2b917095ac939ad26960011112339dcef6bd257c4f3f0eb067cf5a', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('c3e0ed19-7091-59da-af66-b386d2f1d9b9', 'Cinta Kan Membawamu Kembali', 'Dewa 19', 'Bintang Lima', 261,
        'cinta-kan-membawamu-kembali.mp3', 'cinta-kan-membawamu-kembali.low.mp3', 'cinta-kan-membawamu-kembali.jpg',
        $lrc$[00:26.34] Tiba saat mengerti
[00:30.62] Jerit suara hati
[00:33.34] Letih meski mencoba
[00:37.67] Melabuhkan
[00:41.15] Rasa yang ada
[00:46.86] Mohon tinggal sejenak
[00:51.10] Lupakanlah waktu
[00:53.86] Temani air mataku
[00:58.01] Teteskan lara
[01:01.89] Merajut asa, menjalin mimpi
[01:08.86] Endapkan sepi-sepi
[01:13.83] 
[01:16.48] Cinta 'kan membawamu
[01:21.05] 
[01:25.47] Kembali di sini
[01:28.92] Menuai rindu, membasuh perih
[01:35.53] Bawa serta dirimu
[01:39.76] 
[01:44.48] Dirimu yang dulu
[01:47.56] Mencintaiku apa adanya
[01:54.62] 
[01:59.05] Saat dusta mengalir
[02:03.37] Jujurkanlah hati
[02:05.51] Genangkan batin jiwamu
[02:10.06] Genangkan cinta
[02:13.78] Seperti dulu, saat bersama
[02:20.56] Tak ada keraguan
[02:25.22] 
[02:28.55] Cinta 'kan membawamu
[02:33.38] 
[02:37.63] Kembali di sini
[02:40.75] Menuai rindu, membasuh perih
[02:47.40] Bawa serta dirimu
[02:51.95] 
[02:56.19] Dirimu yang dulu
[02:59.65] Mencintaiku apa adanya
[03:05.83] 
[03:09.79] Cinta 'kan membawamu
[03:14.15] 
[03:18.43] Kembali di sini
[03:22.18] Menuai rindu, membasuh perih
[03:28.62] Bawa serta dirimu
[03:33.24] 
[03:37.47] Dirimu yang dulu
[03:40.96] Mencintaiku apa adanya
[03:47.36] Cinta 'kan membawamu
[03:51.35] 
[03:56.12] Kembali di sini
[03:59.55] Menuai rindu, membasuh perih
[04:05.24]$lrc$,
        '{}', 5882500, '236d5579f9e4de39aa162d2450702d4741a7a5da1b849a8ea96770e733a86645', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('03afda88-113b-537d-80c0-f120906db844', 'Resah', 'Payung Teduh', 'Dunia Batas', 220,
        'resah.mp3', 'resah.low.mp3', 'resah.jpg',
        $lrc$[00:15.09] Pa-ra-ra-ra-ra
[00:18.21] Pa-ra-ra-ra-ra
[00:21.90] Pa-ra-ra-ra-ra
[00:24.96] Pa-ra-ra-ra-ra
[00:28.74] Pa-ra-ra-ra-ra
[00:32.20] Pa-ra-ra-ra-ra
[00:35.60] Oh-oh-oh
[00:39.52] 
[00:42.53] Aku ingin berjalan bersamamu
[00:49.50] Dalam hujan dan malam gelap
[00:56.26] Tapi aku tak bisa melihat matamu
[01:10.50] Aku ingin berdua denganmu
[01:17.57] Di antara daun gugur
[01:24.99] Aku ingin berdua denganmu
[01:31.94] Tapi aku hanya melihat keresahanmu
[01:43.20] Pa-ra-ra-ra-ra
[01:47.43] 
[01:59.91] Pa-ra-ra-ra-ra
[02:03.90] Pa-ra-ra-ra-ra
[02:07.11] Pa-ra-ra-ra-ra
[02:11.32] Pa-ra-ra-ra-ra
[02:14.41] Pa-ra-ra-ra-ra
[02:18.04] Uh-uh, uh-uh
[02:25.16] Aku menunggu dengan sabar
[02:31.90] Di atas sini, melayang-layang
[02:39.32] Tergoyang angin menantikan tubuh itu
[02:50.26] 
[02:53.22] Aku ingin berdua denganmu
[03:00.06] Di antara daun gugur
[03:07.33] Aku ingin berdua denganmu
[03:14.07] Tapi aku hanya melihat keresahanmu
[03:24.21] Ingin berdua denganmu
[03:28.19] Di antara daun gugur
[03:35.36] Aku ingin berdua denganmu
[03:42.28] Tapi aku hanya melihat keresahanmu
[03:50.97]$lrc$,
        '{}', 4994306, '56b6a1dfc248ae2d49daf624378719375096a3366fe70aac9b959a8b0d7a5ec8', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('0edba58f-5d05-535d-adff-0cdefdd4504c', 'Fana', 'Fourtwnty', 'Ego & Fungsi Otak', 359,
        'fana.mp3', 'fana.low.mp3', 'fana.jpg',
        $lrc$[00:17.49] Di depan teras rumah
[00:23.16] Fana merah jambu, ku berdua
[00:34.96] Momen-momen tak palsu
[00:40.74] Air tuhan turun, aromamu
[00:51.31] Tersalurkan aliran syaraf buntu
[00:59.97] Martin tua media pembuka
[01:12.01] Berdansa sore hariku
[01:17.32] Sejiwa alam dan duniamu
[01:21.44] Melebur sifat kakuku
[01:30.21] 
[01:37.34] Hal bodoh jadi lucu
[01:44.01] Obrolan tak perlu kala itu
[01:54.25] Tersalurkan aliran syaraf buntu
[02:02.88] Martin tua media pembuka
[02:13.93] Berdansa sore hariku
[02:18.36] Sejiwa alam dan duniamu
[02:22.66] Melebur sifat kakuku
[02:31.19] Rasanya tak cukup waktu
[02:35.82] Terlalu cepat berlalu
[02:40.06] Soreku nyaman denganmu
[02:47.57] Menarilah, menarilah
[02:56.55] Menarilah denganku
[03:05.16] Genggam tangan cokelatku
[03:08.70] Berputar-putar denganku
[03:13.57] Menarilah denganku
[03:21.63] Menarilah, menarilah
[03:53.10] Tersalurkan aliran syaraf buntu
[04:01.07] Martin tua media pembuka
[04:09.75] Tersalurkan aliran syaraf buntu
[04:18.22] Martin tua media pembuka
[04:31.90] Media pembuka
[04:39.95] Berdansa sore hariku
[04:44.62] Sejiwa alam dan duniamu
[04:48.97] Melebur sifat kakuku
[04:57.31] Rasanya tak cukup waktu
[05:02.16] Terlalu cepat berlalu
[05:06.38] Soreku nyaman denganmu
[05:13.79] Menarilah, menarilah
[05:22.97] Menarilah denganku
[05:31.20] Genggam tangan cokelatku
[05:35.53] Berputar-putar denganku
[05:40.21] Menarilah denganku
[05:49.01] Menarilah
[05:54.42]$lrc$,
        '{}', 8146942, '6dc4858a34853ae8014f711ff2758a11e2f02e9ce13c607ec8a127ac6c4d33a2', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('670afccc-66aa-5f6e-bc65-b4d0b3e2bb9d', 'Bintang Massa Aksi', '.Feast', 'Membangun & Menghancurkan', 219,
        'bintang-massa-aksi.mp3', 'bintang-massa-aksi.low.mp3', 'bintang-massa-aksi.jpg',
        $lrc$[00:36.71] Bawa temanmu yang centang biru
[00:40.54] Lawyer, sponsor, partaimu
[00:42.82] Mana? Aku tak takut!
[00:46.22] Kuberikan tantangan untukmu
[00:50.36] Coba buatku kalut
[00:52.67] Ayo sini, pengecut!
[00:55.15] S'karang mana paham usangmu?
[00:58.72] Dasar maskulin rapuh
[01:01.08] Lemah, permisif, angkuh
[01:03.32] Juara titik jenuh
[01:06.69] Kalengan! Hanya melek jualan!
[01:10.24] Otak encer oplosan!
[01:12.83] Jalan ke pengasingan!
[01:15.17] Sekarang, api bintang jatuh
[01:18.30] Aku yang terpilih
[01:20.70] Aku 'kan taklukkan jalanan
[01:25.31] Aku 'kan taklukkan angkasa
[01:29.93] Aku yang dipercaya untuk menggembala
[01:35.02] Aku adalah median semua massa
[01:42.71] Sini, mana teman-temanmu?
[01:45.80] Hilang satu-persatu
[01:48.16] Perlahan jadi batu
[01:50.47] Mulai enggan membantu
[01:53.24] Putuskan, menyerahlah sekarang!
[01:56.81] Tutup akun sekarang!
[01:59.38] Menyerahlah dan pulang!
[02:01.91] Bela dan perjuangkan berbagai hal yang usang
[02:06.53] Keropos dan berkarang
[02:09.14] Mundurlah dan menghilang!
[02:12.70] 
[02:31.64] Aku 'kan taklukkan jalanan
[02:36.51] Aku 'kan taklukkan angkasa
[02:40.65] Aku yang dipercaya untuk menggembala
[02:45.79] Aku adalah median semua massa
[02:51.04] Aku 'kan taklukkan jalanan
[02:55.97] Aku 'kan taklukkan pikiran
[03:00.56] Aku yang dipercaya untuk menggembala
[03:05.40] Aku adalah median semua massa
[03:11.53]$lrc$,
        '{}', 5025194, '33ba6dca3debbdb7eb350b59895129050dee1b74d8468bbd596c063db0f8f5aa', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('31ded114-19cf-5337-bab1-40e116339d18', 'Kesempurnaan Cinta', 'Rizky Febian', 'Rizky Febian', 215,
        'kesempurnaan-cinta.mp3', 'kesempurnaan-cinta.low.mp3', 'kesempurnaan-cinta.jpg',
        $lrc$[00:13.45] Kau dan aku tercipta oleh waktu
[00:20.08] Hanya untuk saling mencintai
[00:26.84] Mungkin kita ditakdirkan bersama
[00:33.32] Merajut kasih, menjalin cinta
[00:39.32] Berada di pelukanmu, mengajarkanku
[00:44.78] Apa artinya kenyamanan, kesempurnaan cinta
[00:52.77] Berdua bersamamu, mengajarkanku
[00:58.14] Apa artinya kenyamanan, kesempurnaan cinta
[01:06.76] Kau dan aku (kau dan aku) tercipta oleh waktu
[01:13.55] Hanya untuk saling mencintai
[01:20.14] Mungkin kita ditakdirkan bersama
[01:26.70] Merajut kasih, menjalin cinta
[01:32.76] Berada di pelukanmu, mengajarkanku
[01:38.11] Apa artinya kenyamanan, kesempurnaan cinta
[01:46.07] Berdua bersamamu, mengajarkanku
[01:51.23] Apa artinya kenyamanan, kesempurnaan cinta
[02:00.88] Tak pernah terbayangkan olehku (tak terbayangkan olehku)
[02:07.51] Bila kautinggalkan aku
[02:14.24] Hancurlah hatiku
[02:17.43] Musnah harapanku, Sayang, ha-ah-ah
[02:26.98] 
[02:29.21] Berada di pelukanmu, mengajarkanku
[02:34.76] Apa artinya kenyamanan, kesempurnaan cinta
[02:42.56] Berada di pelukanmu, mengajarkanku
[02:48.15] Apa artinya kenyamanan, kesempurnaan cinta
[02:55.91] Berdua bersamamu, mengajarkanku
[03:01.37] Apa artinya kenyamanan, kesempurnaan cinta
[03:11.22] 
[03:15.52] Hu-hu-uh
[03:22.59] Ho-ho-oh
[03:25.43] Ho-ho-ho-oh
[03:27.02]$lrc$,
        '{}', 5077166, '0da72c734d037bc3b1c10e48c844226f697a03ef9a8940c772c541addf95c8c9', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('ef484f2a-3560-50fa-b8a3-886547bf031a', 'Teh Hijau Tulus (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 200,
        'teh-hijau-tulus-slow-remix.mp3', 'teh-hijau-tulus-slow-remix.low.mp3', 'teh-hijau-tulus-slow-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 4499659, '973cc3ac9c7dcf7cc692a9ceddf1194a65ef27797321a1978d9a624449e27269', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('75e8fcb4-083c-559f-8fa8-7f55eb34e68b', 'Sou Favela (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 248,
        'sou-favela-slow-remix.mp3', 'sou-favela-slow-remix.low.mp3', 'sou-favela-slow-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 5648461, '6d95f2fd4282d0634538b24092aac9182fadacbef2e60b5a7fc977772fee15c0', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('2590a785-3caf-5b5e-a1e8-8f079411b2b2', 'MBG Mas Bahlil Ganteng (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 224,
        'mbg-mas-bahlil-ganteng-slow-remix.mp3', 'mbg-mas-bahlil-ganteng-slow-remix.low.mp3', 'mbg-mas-bahlil-ganteng-slow-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 5171536, 'f0aa5918eadb08605bb70703df4c823c2b672fe392b7ab6df7e543a1ad639bad', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('f20323a8-957e-5958-9db9-24b33db6333c', 'Tresno Tekane Mati (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 327,
        'tresno-tekane-mati-slow-remix.mp3', 'tresno-tekane-mati-slow-remix.low.mp3', 'tresno-tekane-mati-slow-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 7467848, '9975eadb19b03d18d0acb0561092912c8c9b5db7c00c90480fbee2dd5dfa96db', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('8e2478aa-3410-5f1c-876c-3442f2a37893', 'Aku Anak Kampung (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 236,
        'aku-anak-kampung-slow-remix.mp3', 'aku-anak-kampung-slow-remix.low.mp3', 'aku-anak-kampung-slow-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 5345318, '7e2527363b0c047b6a6c0c43e370718e9abba26e52646b1ae84f25cd18a341df', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('46861d09-5842-5fba-ae49-d2daec40a130', 'Split In Two (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 202,
        'split-in-two-slow-remix.mp3', 'split-in-two-slow-remix.low.mp3', 'split-in-two-slow-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 4632302, '76db84cc681f0029e53383a9144d4e949f04158057c4106f4715502ff5af5ed9', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('d3586e9e-9b89-5514-a92c-51b3e4c6961e', 'Helikopter Turun ke Padang x Anak Kampung (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 299,
        'helikopter-turun-ke-padang-x-anak-kampun-remix.mp3', 'helikopter-turun-ke-padang-x-anak-kampun-remix.low.mp3', 'helikopter-turun-ke-padang-x-anak-kampun-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 6713715, 'e123224bed884772c0a39d0bc5ddbed8f6442118113b6adbc18105987471afdf', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('b605c973-267b-5c3b-bb45-7e10d18677d6', 'I Wanna Feel Like x Ninix Titanic (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 235,
        'i-wanna-feel-like-x-ninix-titanic-slow-r-remix.mp3', 'i-wanna-feel-like-x-ninix-titanic-slow-r-remix.low.mp3', 'i-wanna-feel-like-x-ninix-titanic-slow-r-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 5405597, 'b3d1ba3d8326b43de98324d807ca0d1cea8cade03077d55dbdd408056c2f9724', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('61fb2858-99a1-5696-81ad-0d1dfc3484d8', 'Forever Young x Sekuat Hatimu (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 252,
        'forever-young-x-sekuat-hatimu-slow-remix.mp3', 'forever-young-x-sekuat-hatimu-slow-remix.low.mp3', 'forever-young-x-sekuat-hatimu-slow-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 5828309, '35686a8cb13367fefe907ff6f6645df1cc2c209eccf1afcdbefa0718bd701c50', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('7a175d8f-96c4-52e7-82c0-0c8cfc2e5e6a', 'Menerima Luka (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 183,
        'menerima-luka-slow-remix.mp3', 'menerima-luka-slow-remix.low.mp3', 'menerima-luka-slow-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 4141425, 'c3845e4117540fa8d1deab668f4c1404556a61ae0b36fb12e5a6540a5dec886e', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

commit;