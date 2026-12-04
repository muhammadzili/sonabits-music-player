-- Lagu tambahan Sonabits (hasil pipeline add_songs.py)
begin;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('161a8ad9-88b9-5e47-b601-fe8f5b92fa53', 'Lantas', 'Juicy Luicy', 'Sentimental', 234,
        'lantas.mp3', 'lantas.low.mp3', 'lantas.jpg',
        $lrc$[00:09.64] Lima hari sudah kurindu
[00:15.25] Tak bisa ku menghubungimu
[00:20.00] Kau sedang dengan dirinya, sedang kita rahasia
[00:25.71] Kapankah kau ada waktu sembunyi untuk bertemu?
[00:32.05] Baru kausapa, ku tersipu
[00:37.61] Kaupuji, lupa amarahku
[00:42.34] Karena kau paling tahu cara lemahkan hatiku
[00:48.12] Walau tak ada yang pasti, yang kauberi hanya mimpi
[00:54.67] Lantas mengapa ku masih menaruh hati?
[01:00.31] Padahal ku tahu kau t'lah terikat janji
[01:05.63] Keliru ataukah bukan? Tak tahu
[01:11.12] Lupakanmu, tapi aku tak mau
[01:16.84] 
[01:19.53] Oh-wo-oh
[01:22.21] Baru kausapa, ku tersipu (tersipu)
[01:27.94] Kaupuji, lupa amarahku
[01:32.88] Karena kau paling tahu (paling tahu) cara lemahkan hatiku (hatiku)
[01:38.30] Walau tak ada yang pasti, yang kauberi hanya mimpi
[01:44.88] Lantas mengapa ku masih menaruh hati?
[01:50.48] Padahal ku tahu kau t'lah terikat janji
[01:55.65] Keliru ataukah bukan? Tak tahu
[02:01.24] Lupakanmu, tapi aku tak mau
[02:07.19] Pantaskah aku menyimpan rasa cemburu?
[02:12.74] Padahal bukan aku yang memilikimu
[02:17.92] Sanggup sampai kapankah? Ku tak tahu
[02:23.79] Akankah akal sehat menyadarkanku?
[02:30.29] 
[02:32.82] 
[02:36.55] Oh-wo-oh
[02:44.82] Uh-uh
[02:49.12] Lantas mengapa ku masih menaruh hati?
[02:54.74] Lantas mengapa ku masih menaruh hati?
[03:00.48] Padahal ku tahu kau t'lah terikat janji
[03:05.44] Keliru ataukah bukan? Tak tahu
[03:11.18] Lupakanmu, tapi aku tak mau (pantaskah ku)
[03:17.04] Pantaskah aku ('tuk menyimpan)
[03:19.94] Untuk menyimpan (rasa cemburu?)
[03:24.39] Kar'na bukan aku yang milikimu
[03:27.99] Sanggup sampai kapankah? Ku tak tahu
[03:33.45] Akankah akal sehat menyadarkanku?
[03:40.44]$lrc$,
        '{}', 5521605, '3994a5034d8aa40e4ec0591a38c92efedc6ae4c5ad59e8ea0e18d10d8df177b0', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('acb1b669-4df6-5b9c-8fa7-964278c7e537', 'Cari Jodoh', 'Wali', 'Cari Jodoh', 253,
        'cari-jodoh.mp3', 'cari-jodoh.low.mp3', 'cari-jodoh.jpg',
        $lrc$[00:16.73] Apa salahku? Apa salah ibuku?
[00:20.82] Hidupku dirundung pilu
[00:24.91] Tak ada yang mau dan menginginkan aku
[00:29.09] 'Tuk jadi pengobat pilu
[00:33.01] 'Tuk jadi penawar rindu
[00:37.23] 'Tuk jadi kekasih hatiku
[00:45.01] 
[01:01.77] Timur ke barat, selatan ke utara
[01:05.95] Tak juga aku berjumpa
[01:09.92] Dari musim duren hingga musim rambutan
[01:14.12] Tak kunjung aku dapatkan
[01:18.39] Tak jua aku temukan
[01:22.49] Oh, Tuhan, inikah cobaan?
[01:30.30] Ibu-ibu, Bapak-bapak, siapa yang punya anak?
[01:34.43] Bilang aku, aku yang tengah malu
[01:37.77] Sama teman-temanku
[01:39.86] Kar'na cuma diriku yang tak laku-laku
[01:46.79] Pengumuman, pengumuman, siapa yang mau bantu?
[01:50.72] Tolong aku, kasihani aku
[01:53.99] Tolong carikan diriku kekasih hatiku
[01:58.29] Siapa yang mau?
[02:03.46] Timur ke barat, selatan ke utara
[02:07.33] Tak juga aku berjumpa
[02:11.63] Dari musim duren hingga musim rambutan
[02:15.74] Tak kunjung aku dapatkan
[02:19.78] Tak jua aku temukan
[02:23.95] Oh, Tuhan, inikah cobaan?
[02:31.89] Ibu-ibu, Bapak-bapak, siapa yang punya anak?
[02:35.98] Bilang aku, aku yang tengah malu
[02:39.33] Sama teman-temanku
[02:41.36] Kar'na cuma diriku yang tak laku-laku
[02:48.21] Pengumuman, pengumuman, siapa yang mau bantu?
[02:52.37] Tolong aku, kasihani aku
[02:55.49] Tolong carikan diriku kekasih hatiku
[02:59.72] Siapa yang mau? Uh-uh
[03:08.88] 
[03:21.27] Ibu, Bapak, punya anak
[03:24.71] Bilang, bilang aku, aku yang tengah malu
[03:28.45] Sama teman-temanku
[03:30.55] Kar'na cuma diriku yang tak laku-laku, wo-o-o-oh
[03:36.76] Pengumuman, pengumuman, siapa yang mau bantu?
[03:41.87] Tolong, ah, kasihani aku
[03:44.77] Tolong, carikan diriku kekasih hatiku
[03:48.94] Siapa yang mau? Wo-o-o-oh
[03:53.07] Ku tak laku-laku, wo-o-o-oh
[03:57.27] Ku tak laku-laku, wo-o-o-oh
[04:01.48] Ku tak laku-laku
[04:08.34]$lrc$,
        array['Faank [Vocals]', 'Ape [Guitar]', 'Ovie [Keyboard]', 'Tomi [Drums]'], 5658585, '9749d7bc4f3fd5386689a70ed297d67f44815783366b8ab294fe563ebf92a610', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('24564a8f-6336-5aa4-bbe0-de8371c61536', 'menghancurkan', '.Feast', 'Membangun & Menghancurkan', 282,
        'menghancurkan.mp3', 'menghancurkan.low.mp3', 'menghancurkan.jpg',
        $lrc$[00:15.79]Gunting, batu dan kertas
[00:22.92]Semua cara kucoba
[00:30.64]Tiban perih yang ada
[00:38.38]Dengan sakit terbaru
[00:44.45]Aku menuai abu
[00:48.13]Darah dalam sela kuku
[00:53.63]Mempertontonkan pilu
[01:08.99]Gajah, semut, manusia
[01:16.65]Berputar di pusara
[01:24.45]Di nyawa berikutnya
[01:31.87]Lihat aku berduka
[01:38.32]Aku menuai abu
[01:42.01]Darah dalam sela kukuku
[01:47.41]Mempertontonkan pilu
[01:53.44]Aku tak jemu-jemu
[01:57.26]Siarkan nanah dan retak dalam hatiku
[02:02.82]Tarik tiket ke dunia
[02:12.02]Kupasang tarif 'tuk pasang
[02:20.73]Mata yang menyaksikan
[02:29.41]Bersorak untuk jiwa yang rusak
[02:39.37]Tayangkan langsung
[02:42.73]Di panggung, di ponsel
[02:46.63]Di algoritma
[03:33.53]Aku menuai abu
[03:37.28]Darah dalam sela kukuku
[03:42.65]Mempertontonkan pilu
[03:48.79]Aku tak jemu-jemu
[03:52.34]Siarkan nanah dan retak dalam hatiku
[03:57.99]Tarik tiket ke dunia
[04:21.07]Aku membangun dan aku menghancurkan
[04:24.98]Aku membangun dan aku menghancurkan
[04:28.98]Aku membangun dan aku menghancurkan
[04:32.60]Aku membangun dan aku menghancurkan$lrc$,
        array['Baskara Putra [Vocals]'], 6762068, '19c84ca2bdf574035e186f70560d78010fe3f2ae397a7c69c5db651279805c0b', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('6e0ab4ac-5d46-51f3-a911-14e723744c28', 'Lagu Selepas Hujan', 'Dongker', 'Lagu Selepas Hujan', 213,
        'lagu-selepas-hujan.mp3', 'lagu-selepas-hujan.low.mp3', 'lagu-selepas-hujan.jpg',
        $lrc$[00:27.19] Rindu dan rintiknya
[00:31.14] Tergenang di jalan
[00:35.49] Selepas hujan
[00:38.27] Kuingin pulang mencarimu
[00:43.78] Lubang-lubang aspal
[00:48.48] Mencelakai warga
[00:51.90] Tata letak kota
[00:54.83] Tak pernah pedulikan aku
[01:00.37] Hidup memang bukan pilihan
[01:04.86] 
[01:08.07] Semoga kita takkan menyesal
[01:14.09] 
[01:16.56] Kita terus berlari sampai mampus
[01:20.71] Bahkan tangan kaki kita pun terputus
[01:25.14] Niat baik kita memang selalu tulus
[01:28.02] Tapi takkan cukup selalu tutup mulut
[01:31.47] Husss
[01:33.11] Kuterjebak melankolia
[01:38.89] 
[01:58.65] Kunyalakan Jimny dan Astreaku
[02:02.58] Untuk segera berangkat subuh nanti
[02:06.83] Dengan bahan bakar subsidi gagal
[02:10.09] Rakyat pun bersabar menanti ajal
[02:15.35] Hidup memang bukan pilihan
[02:19.84] 
[02:23.26] Semoga kita takkan menyesal
[02:28.38] 
[02:31.61] Kita terus berlari sampai mampus
[02:35.88] Bahkan tangan kaki kita pun terputus
[02:40.27] Niat baik kita memang selalu tulus
[02:43.89] Tapi takkan cukup selalu tutup mulut
[02:48.81] Tangis yang tragis di reruntuh kota
[02:57.10] Senyum yang manis di wajahmu cinta
[03:05.02] Kuterjebak melankolia
[03:09.93] 
[03:13.19] Semoga kita bahagia
[03:16.25]$lrc$,
        '{}', 5203644, '5612c8e248eee8b5a19964484013796c7cb425f701edbe63dd4da820f0215a7b', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('e18b3732-5b18-5b96-b9f4-902ea34f5c58', 'Si Udin Bertanya', 'Wali', 'Religi', 259,
        'si-udin-bertanya.mp3', 'si-udin-bertanya.low.mp3', 'si-udin-bertanya.jpg',
        $lrc$[00:23.77] Si Udin datang kepadaku
[00:30.79] Saat itu malam pukul tujuh
[00:38.11] Dia bertanya doa bahagia
[00:46.40] Kujawab, "Inilah doanya"
[00:53.52] ربنا آتنا في الدنيا حسنة
[01:00.89] وفي الآخرة حسنة
[01:06.46] وقنا عذاب النار
[01:13.62] ربنا آتنا في الدنيا حسنة (أمين، أمين، أمين، أمين)
[01:21.24] وفي الآخرة حسنة (أمين، أمين، أمين)
[01:26.76] وقنا عذاب النار (أمين، أمين، أمين)
[01:33.40] Lalu, esoknya si Udin lagi bertanya
[01:41.01] "Apa doa agar masuk surga?"
[01:48.44] Dan kujawab, "Ente banyak tanya"
[01:56.50] "Baiklah, ini pun doanya"
[02:03.64] ربنا آتنا في الدنيا حسنة
[02:11.02] وفي الآخرة حسنة
[02:16.68] وقنا عذاب النار
[02:23.81] ربنا آتنا في الدنيا حسنة (أمين، أمين، أمين، أمين)
[02:31.43] وفي الآخرة حسنة (أمين، أمين، أمين)
[02:36.83] وقنا عذاب النار (أمين، أمين، أمين)
[02:43.75] 
[03:02.74] ربنا آتنا في الدنيا حسنة
[03:10.21] وفي الآخرة حسنة
[03:15.75] وقنا عذاب النار (ربنا)
[03:23.08] ربنا آتنا في الدنيا حسنة
[03:30.40] وفي الآخرة حسنة
[03:36.09] وقنا عذاب النار
[03:43.28] ربنا آتنا في الدنيا حسنة (أمين، أمين، أمين، أمين)
[03:50.85] وفي الآخرة حسنة (أمين، أمين، أمين)
[03:56.25] وقنا عذاب النار (أمين، أمين، أمين)
[04:03.70] وقنا عذاب النار (أمين، أمين، أمين)
[04:12.64]$lrc$,
        array['Faank [Vocals]', 'Ape [Guitar]', 'Ovie [Keyboard]', 'Tomi [Drums]'], 6168504, 'fc1464c8fecb492e2a85b898a8516a00567f210ecb2c2cd35795fb420a984690', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('a12ad07c-7731-5d0a-9473-130b9711f562', 'Negoro Angin (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 376,
        'negoro-angin-remix.mp3', 'negoro-angin-remix.low.mp3', 'negoro-angin-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 8647016, '6bcd6a7baa5b8d1388f72c3ffa7b953ac5fea2af74de178f99ce227797ade368', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('001ee045-77ff-55b1-8ee2-d007b582cddb', 'Body Pata Pata Cantik Jelita (Slow Remix)', 'Maman Fvndy', 'Slow Remix', 223,
        'body-pata-pata-remix.mp3', 'body-pata-pata-remix.low.mp3', 'body-pata-pata-remix.jpg',
        null,
        array['Maman Fvndy [Remix]'], 5052344, 'f91b7df9bc38c7ccacbde13efc228bd94467f08ffb8a8fb1d5cc7d61860e8732', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

commit;