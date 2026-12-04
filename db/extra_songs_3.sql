-- Lagu tambahan Sonabits (hasil pipeline add_songs.py)
begin;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('5721dd53-9c4c-57c8-8c16-87512d7155fe', 'Secukupnya', 'Hindia', 'Menari Dengan Bayangan', 205,
        'secukupnya.mp3', 'secukupnya.low.mp3', 'secukupnya.jpg',
        $lrc$[00:09.50] Kapan terakhir kali kamu dapat tertidur tenang?
[00:15.92] (Renggang)
[00:19.13] 'Tak perlu memikirkan tentang apa yang akan datang
[00:24.98] Di esok hari
[00:26.97] Tubuh yang berpatah hati
[00:29.45] Bergantung pada gaji
[00:31.79] Berlomba jadi asri
[00:34.23] Mengais validasi
[00:36.58] Dan akupun terhadir
[00:38.56] Seakan paling mahir
[00:41.05] Menenangkan dirimu yang merasa terpinggirkan dunia
[00:48.33] 'Tak pernah adil
[00:50.25] Kita semua gagal
[00:52.74] Angkat minumanmu
[00:54.80] Bersedih bersama-sama
[00:57.46] (Aa-aa-aa-aa- aa)
[01:00.47] Sia- sia
[01:02.11] (Pada akhirnya)
[01:05.28] Putus asa
[01:07.26] (Terekam pedih semua)
[01:10.32] Masalahnya
[01:12.43] (Lebih dari yang)
[01:14.81] Secukupnya
[01:16.04] 
[01:20.86] 
[01:25.07] Rekam gambar dirimu yang terabadikan bertahun silam
[01:32.49] Putra putri sakit hati
[01:35.49] Ayah ibu sendiri
[01:37.69] Komitmen lama mati
[01:40.12] Hubungan yang menyepi
[01:42.23] Wisata masa lalu
[01:44.58] Kau hanya merindu
[01:46.95] Mencari pelarian
[01:49.34] Dari pengabdian
[01:51.60] Yang terbakar sirna
[01:54.09] Mengapur berdebu
[01:56.32] Kita semua gagal
[01:58.88] Ambil sedikit tisu
[02:00.75] Bersedihlah secukupnya
[02:03.52] (Aa- aa- aa- aa- aa)
[02:06.51] Secukupnya
[02:08.32] (Kan masih ada)
[02:11.19] Penggantinya
[02:13.17] Belum waktunya kau bisa
[02:15.86] Menjawabnya
[02:17.64] (Aa- aa-aa- aa-aa)
[02:20.51] Secukupnya
[02:22.05] Semua yang sirna 'kan kembali lagi
[02:30.20] Semua yang sirna 'kan nanti terganti
[02:39.55]$lrc$,
        '{}', 5119306, '77313173386e4bb8c2fff912398c5e52ba76b4343bc3fd50321f651045f32022', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('911ad1c5-88af-513f-a6e6-5b4f3645c9e1', 'Hati-Hati di Jalan', 'Tulus', 'Manusia', 242,
        'hati-hati-di-jalan.mp3', 'hati-hati-di-jalan.low.mp3', 'hati-hati-di-jalan.jpg',
        $lrc$[00:13.24] Perjalanan membawamu
[00:18.10] Bertemu denganku, ku bertemu kamu
[00:26.58] Sepertimu yang kucari
[00:31.57] Konon aku juga s'perti yang kaucari
[00:40.32] Kukira kita Asam dan Garam
[00:43.93] Dan kita bertemu di Belanga
[00:47.02] Kisah yang ternyata tak seindah itu
[00:53.11] 
[00:57.01] Kukira kita akan bersama
[01:01.79] Begitu banyak yang sama
[01:05.01] Latarmu dan latarku
[01:10.24] Kukira takkan ada kendala
[01:15.17] Kukira ini 'kan mudah
[01:18.45] Kau-aku jadi kita
[01:23.12] Kasih sayangmu membekas
[01:28.12] Redam kini sudah pijar istimewa
[01:36.68] Entah apa maksud dunia
[01:41.49] Tentang ujung cerita, kita tak bersama
[01:50.30] Semoga rindu ini menghilang
[01:53.73] Konon katanya waktu sembuhkan
[01:57.06] Akan adakah lagi yang sepertimu?
[02:03.66] Kukira kita akan bersama
[02:08.49] Begitu banyak yang sama
[02:11.63] Latarmu dan latarku
[02:16.99] Kukira takkan ada kendala
[02:21.78] Kukira ini 'kan mudah
[02:25.06] Kau-aku jadi kita
[02:31.03] Kau melanjutkan perjalananmu
[02:37.83] Ku melanjutkan perjalananku
[02:44.72] 
[02:48.34] Uh-uh, uh-uh
[02:53.40] 
[02:56.97] Kukira kita akan bersama
[03:01.75] Begitu banyak yang sama
[03:05.09] Latarmu dan latarku
[03:10.38] Kukira takkan ada kendala
[03:15.13] Kukira ini 'kan mudah
[03:18.36] Kau-aku jadi kita
[03:21.70] Kukira kita akan bersama
[03:30.05] 
[03:37.77] Hati-hati di jalan
[03:47.28]$lrc$,
        '{}', 5875129, '3b21b9b9979fd7197a87caf00e140cb72459056467978b06007a40da9db73da4', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('55639e3e-24d4-5ca0-b10a-4b8545048241', 'Rumpang', 'Nadin Amizah', 'Selamat Ulang Tahun', 324,
        'rumpang.mp3', 'rumpang.low.mp3', 'rumpang.jpg',
        $lrc$[00:10.17] Pagi tadi, aku masih menangis
[00:16.21] Ada rasa yang tak kunjung mati
[00:22.14] Ada seseorang di atasku
[00:28.02] Menahan semua rasa malu
[00:34.07] Sempat ku berpikir masih bermimpi
[00:40.31] 24/7 tanpa henti
[00:46.25] Matahari dan bulan saksinya
[00:52.28] Ada rasa yang tak mau hilang
[00:58.13] Aku takut sepi
[01:01.20] Tapi yang lain tak berarti
[01:10.35] Katanya, mimpiku 'kan terwujud
[01:15.96] Mereka lupa tentang mimpi buruk
[01:22.21] Tentang kata "Maaf, sayang, aku harus pergi"
[01:34.38] Sudah kuucap semua pinta
[01:40.07] Sebelum ku memejamkan mata
[01:45.69] Tapi s'lalu saja kamu tetap harus pergi
[01:54.15] 
[01:59.41] Sempat ku berpikir masih bermimpi
[02:05.80] Bertahun berlanjut tanpa henti
[02:11.72] Kulitmu yang memudar saksinya
[02:17.80] Tetap rasaku tak pernah hilang
[02:23.17] Aku takut sepi
[02:26.92] Tapi yang lain tak berarti
[02:35.93] Katanya, mimpiku 'kan terwujud
[02:41.66] Mereka lupa tentang mimpi buruk
[02:47.70] Tentang kata "Maaf, sayang, aku harus pergi"
[02:59.91] Sudah kuucap semua pinta
[03:05.74] Sebelum ku memejamkan mata
[03:11.20] Tapi s'lalu saja kamu tetap harus pergi
[03:26.28] 
[03:44.54] Banyak yang tak ku ahli
[03:51.12] Begitu pula menyambutmu pergi
[03:57.97] Banyak yang tak ku ahli
[04:04.41] Begitu pula menyambutmu pergi
[04:11.33] Banyak yang tak ku ahli
[04:17.73] Begitu pula menyambutmu tak kembali
[04:30.03] 
[04:38.03] Katanya, mimpiku akan terwujud
[04:50.01] Mereka berbohong, mimpiku tetap semu
[05:00.94]$lrc$,
        '{}', 6896942, '900d63ee27ff901465797b3beffe8394a902dc39a037c40f5e99042bd634839b', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('ab296bd1-b036-5498-beed-03e5a07d1efd', 'Untungnya, Hidup Harus Tetap Berjalan', 'Bernadya', 'Sialnya, Hidup Harus Tetap Berjalan', 184,
        'untungnya-hidup-harus-tetap-berjalan.mp3', 'untungnya-hidup-harus-tetap-berjalan.low.mp3', 'untungnya-hidup-harus-tetap-berjalan.jpg',
        $lrc$[00:12.02] Persis setahun yang lalu
[00:14.65] Ku dijauhkan dari yang tak ditakdirkan untukku
[00:23.91] Yang kuingat saat itu
[00:26.55] Yang kulakukan hanya menggerutu angkuh
[00:33.93] Lebih percaya cara-caraku
[00:36.88] Pilih ragukan rencana Sang Maha Penentu
[00:45.31] Untungnya, bumi masih berputar
[00:50.83] Untungnya, ku tak pilih menyerah
[00:57.42] Untungnya, ku bisa rasa
[01:00.64] Hal-hal baik yang datangnya belakangan
[01:30.62] Ada waktu-waktu
[01:37.25] Hal buruk datang berturut-turut
[01:42.69] Semua yang tinggal juga yang hilang
[01:46.01] Seberapapun absurd-nya pasti ada makna
[01:54.09] Untungnya, bumi masih berputar
[01:59.28] Untungnya, ku tak pilih menyerah
[02:05.66] Itu memang paling mudah
[02:08.44] Untungnya, kupilih yang lebih susah
[02:16.30] Untungnya, ku pakai akal sehat
[02:21.74] Untungnya, hidup terus berjalan
[02:28.22] Untungnya, ku bisa rasa
[02:30.90] Hal-hal baik yang datangnya belakangan
[02:43.25] Untungnya-untungnya hidup harus tetap berjalan
[02:51.52]$lrc$,
        '{}', 4272228, '5ea3b9b5ebce491a94d338100b554bb1968c9cbe2609b87cff224b627d49c53e', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('29f89c52-ded0-5454-a450-d8de160f2f9e', 'Sial', 'Mahalini', 'Mahalini', 244,
        'sial.mp3', 'sial.low.mp3', 'sial.jpg',
        $lrc$[00:13.52] Sampai saat ini tak terpikir olehku
[00:21.67] Aku pernah beri rasa pada orang sepertimu
[00:29.56] Seandainya sejak awal tak kuyakinkan diriku
[00:37.64] Tutur kata yang sempurna, tak sebaik yang kukira
[00:45.46] Andai ku tahu semua akan sia-sia
[00:53.41] Takkan kut'rima cinta sesaatmu
[01:00.86] Bagaimana dengan aku terlanjur mencintaimu?
[01:08.99] Yang datang beri harapan, lalu pergi dan menghilang
[01:16.76] Tak terpikirkan olehmu, hatiku hancur kar'namu
[01:24.75] Tanpa sedikit alasan, pergi tanpa berpamitan
[01:33.43] Takkan kut'rima cinta sesaatmu
[01:41.54] Seandainya sejak awal tak kuyakinkan diriku
[01:48.90] Tutur kata yang sempurna, tak sebaik yang kukira
[01:57.48] Andai ku tahu semua akan sia-sia
[02:04.74] Takkan kut'rima cinta sesaatmu
[02:12.79] Bagaimana dengan aku terlanjur mencintaimu?
[02:20.93] Yang datang beri harapan, lalu pergi dan menghilang
[02:28.88] Tak terpikirkan olehmu, hatiku hancur kar'namu
[02:36.91] Tanpa sedikit alasan, pergi tanpa berpamitan
[02:45.46] Takkan kut'rima cinta sesaatmu
[02:50.55] Sial-sialnya ku bertemu dengan cinta semu (semu)
[02:57.36] Tertipu tutur dan caramu
[03:01.42] Seolah cintaiku (cintaiku)
[03:05.55] Puas kaucurangi aku?
[03:08.53] Bagaimana dengan aku terlanjur mencintaimu? (Cintaimu)
[03:16.82] Yang datang beri harapan, lalu pergi dan menghilang
[03:24.74] Tak terpikirkan olehmu, hatiku hancur kar'namu
[03:32.90] Tanpa sedikit alasan, pergi tanpa berpamitan
[03:41.40] Takkan kut'rima cinta sesaatmu
[03:54.71]$lrc$,
        '{}', 5587206, '8b5b4a6beb219196136b78dd68bb6582cfd08071a79b5d4e1c598590c338297a', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('e1e1a2ba-59d0-5623-87ca-ae2ae0b1bf32', 'Kita', 'Sheila On 7', '07 Des', 277,
        'kita.mp3', 'kita.low.mp3', 'kita.jpg',
        $lrc$[00:16.69]Di saat kita bersama
[00:20.57]Di waktu kita tertawa
[00:23.28]Menangis, merenung oleh cinta
[00:32.33]Kau coba hapuskan rasa
[00:35.98]Rasa di mana kau melayang jauh
[00:39.43]Dari jiwaku juga mimpiku
[00:47.93]Biarlah, biarlah
[00:50.93]Hariku dan harimu
[00:55.72]Terbelenggu satu
[00:58.92]Oleh ucapan manismu
[01:02.12]Dan kau bisikkan kata cinta
[01:09.86]Kau telah percikkan rasa sayang
[01:17.73]Pastikan kita seirama
[01:25.51]Walau terikat rasa hina
[01:42.57]Sekilas kau tampak layu
[01:46.51]Jika kau rindukan gelak tawa
[01:50.22]Yang warnai lembar jalan kita
[01:58.21]Reguk dan teguklah
[02:01.13]Mimpiku dan mimpimu
[02:06.00]Terbelenggu satu
[02:09.18]Oleh ucapan janjimu
[02:12.33]Dan kau bisikkan kata cinta
[02:20.18]Kau telah percikkan rasa sayang
[02:27.94]Pastikan kita seirama
[02:35.83]Walau terikat rasa hina
[03:14.76]Dan kau bisikkan kata cinta
[03:22.64]Kau telah percikkan rasa sayang
[03:30.42]Pastikan kita seirama
[03:38.24]Walau terikat rasa hina
[03:45.97]Dan kau bisikkan kata cinta
[03:53.81]Kau telah percikkan rasa sayang
[04:01.63]Akankah kita seirama
[04:09.36]Saat terikat rasa hina?$lrc$,
        '{}', 6247368, '33e14acb27a3a4743bd560f67fcc75835f0fca5fd8fa789a4c4287ce834bc542', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('be1f72ff-bc06-527f-bf5d-40ba6cf3d436', 'Separuh Nafas', 'Dewa 19', 'Bintang Lima', 300,
        'separuh-nafas.mp3', 'separuh-nafas.low.mp3', 'separuh-nafas.jpg',
        $lrc$[00:22.45] Separuh nafasku
[00:27.69] Terbang bersama dirimu
[00:32.04] Saat kau tinggalkanku
[00:37.39] Salahkanku
[00:39.47] Salahkah aku
[00:44.78] Bila aku bukanlah
[00:48.48] Seperti aku yang dahulu?
[00:59.90] Ada makna tergali dari sini
[01:09.63] Dari pertikaian yang terjadi
[01:19.17] Kau hancurkan diriku
[01:24.06] Bila kau tinggalkan aku
[01:30.06] Kau dewiku
[01:38.41] Kembalilah padaku
[01:43.34] Bawa separuh nafasku
[01:48.92] Kau dewiku
[01:55.20] 
[02:05.87] Salahkah aku
[02:11.31] Bila aku bukanlah
[02:15.05] Seperti aku yang dahulu?
[02:26.58] Ada makna tergali dari sini
[02:36.23] Dari pertikaian yang terjadi
[02:45.99] Kau hancurkan diriku
[02:50.75] Bila kau tinggalkan aku
[02:56.46] Kau dewiku
[03:05.11] Kembalilah padaku
[03:09.88] Bawa separuh nafasku
[03:15.57] Kau dewiku
[03:24.49] Ada makna tergali dari sini
[03:33.91] Dari pertikaian yang terjadi
[03:43.50] Kau hancurkan diriku
[03:48.32] Bila kau tinggalkan aku
[03:52.80] (Jangan tinggalkan) Kau dewiku (oh, dewiku)
[04:02.86] Kembalilah padaku
[04:07.52] Bawa separuh nafasku
[04:11.94] (Kembalilah kau) Kau dewiku (oh, dewiku)
[04:22.15] Kau hancurkan diriku
[04:26.80] Bila kau tinggalkan aku
[04:31.21] (Jangan tinggalkan) Kau dewiku (oh, dewiku)
[04:41.34] Kembalilah padaku
[04:45.90] Bawa separuh nafasku
[04:50.44] (Kembalilah kau) Kau dewiku (oh, dewiku)
[04:56.63]$lrc$,
        '{}', 7380163, 'c82d6ad57d55405898ff6d088523661a9f0d2262cc19d0f11eec5b062c05767d', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('8a69411f-8828-56c0-ab13-c8a951dd9997', 'Untuk Perempuan yang Sedang di Pelukan', 'Payung Teduh', 'Dunia Batas', 336,
        'untuk-perempuan-yang-sedang-di-pelukan.mp3', 'untuk-perempuan-yang-sedang-di-pelukan.low.mp3', 'untuk-perempuan-yang-sedang-di-pelukan.jpg',
        $lrc$[00:33.76]Tak terasa gelap pun jatuh
[00:39.54]Di ujung malam menuju pagi yang dingin
[00:46.96]Hanya ada sedikit bintang malam ini
[00:52.62]Mungkin kar'na kau sedang cantik-cantiknya
[01:38.06]Lalu mataku merasa malu
[01:43.38]Semakin dalam ia malu kali ini
[01:50.17]Kadang juga ia takut
[01:56.25]Tatkala harus berpapasan di tengah di pelariannya
[02:04.14]Di malam hari
[02:08.94]Menuju pagi
[02:15.10]Sedikit cemas
[02:21.99]Banyak rindunya
[02:28.15]Uh-hu-hu
[02:31.99]Uh-hu-hu-uh
[03:21.73]Lalu mataku merasa malu
[03:27.38]Semakin dalam ia malu kali ini
[03:34.82]Kadang juga ia takut
[03:40.87]Tatkala harus berpapasan di tengah pelariannya
[03:48.65]Di malam hari
[03:53.56]Menuju pagi
[04:00.12]Sedikit cemas
[04:07.36]Banyak rindunya
[04:13.13]Uh-hu-hu
[04:17.23]Uh-hu-hu, hu-uh
[04:23.35]Di malam hari
[04:30.10]Menuju pagi
[04:36.30]Sedikit cemas
[04:42.81]Banyak rindunya
[04:49.22]Uh-hu-hu
[04:54.14]Uh-hu-hu, hu-uh
[05:02.99]Now it's time to sleeping$lrc$,
        '{}', 6681815, 'bb55c5f14d1a36b0e7007d3a211582b1cfacaa6563998227f350c7a706bf51da', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('6f5517cc-9a6e-5674-a004-46a98eeecaa9', 'Amin Paling Serius', 'Sal Priadi', 'MARKERS AND SUCH PENS FLASHDISKS', 306,
        'amin-paling-serius.mp3', 'amin-paling-serius.low.mp3', 'amin-paling-serius.jpg',
        $lrc$[00:36.30] Aku tahu, kamu lahir dari
[00:43.79] Cantik utuh cahaya rembulan
[00:51.12] Sedang aku dari badai marah riuh yang berisik
[00:58.53] Juga banyak hal-hal yang sedih
[01:05.78] Tapi menurut aku, kamu cemerlang
[01:13.25] Mampu melahirkan bintang-bintang
[01:20.54] Menurutku, ini juga kar'na hebatnya badaimu
[01:28.10] Juga kar'na lembutnya tuturmu
[01:35.49] 'Tuk petualangan ini
[01:39.02] Mari kita ketuk pintu yang sama
[01:46.38] Membawa amin paling serius
[01:50.05] Seluruh dunia
[01:53.72] Bayangkan betapa cantik dan lucunya
[02:00.91] Gemuruh petir ini
[02:04.72] Disanding rintik-rintik yang gemas
[02:11.39] Dan merayakan
[02:15.97] Amin paling serius seluruh dunia
[02:26.05] 
[02:52.95] Aku tahu, kamu tumbuh dari
[03:00.24] Keras kasar sebuah kerutan
[03:07.91] Sedang aku dari pilu, aman yang ternyata palsu
[03:15.15] Juga semua yang terlalu baik
[03:22.50] Tapi menurut aku, kamu cemerlang
[03:30.18] Mampu melahirkan bintang-bintang
[03:37.36] Menurutku, ini juga kar'na lembutnya sikapmu
[03:44.78] Juga sabarmu yang nomor satu
[03:51.94] 'Tuk petualangan ini
[03:55.58] Mari kita ketuk pintu yang sama
[04:03.12] Membawa amin paling serius
[04:06.75] Seluruh dunia
[04:10.56] Bayangkan betapa cantik dan lucunya
[04:17.61] Gemuruh petir ini
[04:21.55] Disanding rintik-rintik yang gemas
[04:27.95] Dan merayakan
[04:32.53] Amin paling serius seluruh dunia
[04:42.05] 
[04:47.38] Amin paling serius seluruh dunia
[04:55.96]$lrc$,
        '{}', 6976026, '69f4149bd73b1e66b4ade036f5e288efcd7203c3b23a8cb2dc62be8d04d03891', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('207c1097-be92-5d92-8929-d8730fdb0f25', 'Kusut', 'Fourtwnty', 'Ego & Fungsi Otak', 260,
        'kusut.mp3', 'kusut.low.mp3', 'kusut.jpg',
        $lrc$[00:44.00] Tolong jauhkan nafsuku
[00:52.50] Dari pesona hawamu
[01:02.25] Aku terjangkit dan sakit
[01:10.88] Terjebak diruang sempit
[01:19.99] Membiru indraku
[01:28.95] Susah payahku melepasmu
[01:38.64] Terlihatku palsu
[01:47.45] Tanpa rasamu menjamahku
[01:52.24] Tanpa ragamu disampingku
[01:59.98] 
[02:09.35] Mungkin bukanlah wujudmu
[02:18.48] Ranjang ternyaman bagiku
[02:27.54] Henti bergumam hati
[02:36.52] Cabutlah biar tak kusut
[02:45.28] Membiru indraku
[02:54.32] Susah payahku melepasmu
[03:03.93] Terlihatku palsu
[03:12.94] Tanpa rasamu menjamahku
[03:17.56] Tanpa ragamu disampingku
[03:22.27] Tanpa eratmu menggenggamku
[03:26.69] Tanpa arahmu
[03:33.29] Lagi
[03:35.02] Menuntunku lagi
[03:41.62] 
[03:43.82] Menuntunku lagi
[03:53.18] Menuntunku lagi
[04:02.38] Menuntunku lagi
[04:09.03]$lrc$,
        '{}', 6162850, '49560ef2ccb0d8fe3cc3db97c38300b284498d17856885126482101eecb8f4fb', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('4928a33d-440e-54b8-83be-8373f32d3b0d', 'Dicari Onty Onty (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 256,
        'dicari-onty-onty-slow-remix.mp3', 'dicari-onty-onty-slow-remix.low.mp3', 'dicari-onty-onty-slow-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 5959972, 'a79b04309059dedb0c281390a7c193a8c46258e8740e5d90f75700859a1a5de9', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('68d15178-ec51-51ae-b257-d8c3b84856f5', 'My Mine Gueh x Astaga Bercanda (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 284,
        'my-mine-gueh-x-astaga-bercanda-slow-remi-remix.mp3', 'my-mine-gueh-x-astaga-bercanda-slow-remi-remix.low.mp3', 'my-mine-gueh-x-astaga-bercanda-slow-remi-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 6466874, '42df57d32575abf234e972be8d916d938800f68a1bb62e79c44648b460d3692c', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('bfe3292c-c55d-5847-a4cf-b4748f9b6b76', 'Su Jauh Sa Tanam Hati (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 287,
        'su-jauh-sa-tanam-hati-slow-remix.mp3', 'su-jauh-sa-tanam-hati-slow-remix.low.mp3', 'su-jauh-sa-tanam-hati-slow-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 6584800, 'a7a18b9d9fbe0b974e48369eb4eac206bd2df638ae6d3d17adbe904cdc299c75', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('a5d47a27-39fd-58ee-be17-99f60b666c95', 'Over You x Ena Ena x All Night (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 229,
        'over-you-x-ena-ena-x-all-night-slow-remi-remix.mp3', 'over-you-x-ena-ena-x-all-night-slow-remi-remix.low.mp3', 'over-you-x-ena-ena-x-all-night-slow-remi-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 5254951, 'd4ee7944c1591f38a3a2e9b91077b69217a27e4e450f0fab2961393b8f92f3ec', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('545eba78-2418-5c5f-8b8d-5fb1c7df6bc4', 'Rindu Aku Rindu Kamu Jadi Satu (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 223,
        'rindu-aku-rindu-kamu-jadi-satu-slow-remi-remix.mp3', 'rindu-aku-rindu-kamu-jadi-satu-slow-remi-remix.low.mp3', 'rindu-aku-rindu-kamu-jadi-satu-slow-remi-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 5143880, 'd4980efd6e786bb6b26e006df41e997f3941033427a655fb2d592391e7633bbc', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('06d963e3-6928-5181-aa40-0338b5ebd290', 'Karena Su Sayang (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 259,
        'karena-su-sayang-slow-remix.mp3', 'karena-su-sayang-slow-remix.low.mp3', 'karena-su-sayang-slow-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 5746997, '0988a66a298f06d3c9dfb256a04f0b1166187589861519075b1297a6bc58a76a', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('a2b3e963-a822-5e4b-a95e-15937a635e6b', 'Amnesia Al Ghazali - Siapakah Dia Bersamamu (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 215,
        'amnesia-al-ghazali-siapakah-dia-bersamam-remix.mp3', 'amnesia-al-ghazali-siapakah-dia-bersamam-remix.low.mp3', 'amnesia-al-ghazali-siapakah-dia-bersamam-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 4990185, 'fe8e727c55a03ba110bd4f151ea53af1a7e0e192087deea9f9d62c5db1154848', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('c20aba41-eb4c-5f85-a782-c3c40361e680', 'Apa Artinya Cinta (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 228,
        'apa-artinya-cinta-slow-remix.mp3', 'apa-artinya-cinta-slow-remix.low.mp3', 'apa-artinya-cinta-slow-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 5176693, 'b05e662613307806174fb703fef5168c012c7951ff36448c64e32c5c9a53eb3d', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('d0ffeff9-cbf0-542e-aa8c-50cfef3e234c', 'Calon Mantu Idaman (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 204,
        'calon-mantu-idaman-slow-remix.mp3', 'calon-mantu-idaman-slow-remix.low.mp3', 'calon-mantu-idaman-slow-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 4637878, '9bfe41e07be0fd497a325a58daf2475505afc4fd540425cf760264197631478d', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('e842e68e-1b52-51de-8e93-5827389d8ce9', 'Jangan Tunggu Lama Lama (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 275,
        'jangan-tunggu-lama-lama-slow-remix.mp3', 'jangan-tunggu-lama-lama-slow-remix.low.mp3', 'jangan-tunggu-lama-lama-slow-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 6411329, 'bff68db792afb2dfdc934ab65f7e25a71943812a94650d51dd2ee3243d5da597', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

commit;