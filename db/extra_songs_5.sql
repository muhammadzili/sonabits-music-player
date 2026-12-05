-- Lagu tambahan Sonabits batch 5 (trending + pop Indonesia + viral barat)
begin;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('83e85c8f-7bf1-5947-8fb1-b2eb598bd2c2', 'Terbelah Jadi Dua', 'Gloria Jessica', 'Terbelah Jadi Dua', 256,
        'terbelah-jadi-dua.mp3', 'terbelah-jadi-dua.low.mp3', 'terbelah-jadi-dua.jpg',
        $lrc$[00:17.93] Cinta memang misteri
[00:25.38] Terkadang ingkar janji
[00:32.43] Buktinya kualami
[00:37.84] Aku dicintai
[00:41.55] Juga disakiti
[00:49.23] Hatimu libatkan yang lain
[00:56.40] Membuat cintamu
[01:01.99] Terbelah jadi dua
[01:05.30] Batinmu libatkan yang lain
[01:11.47] Merasuk hatimu
[01:17.06] Jiwaku rusak karenamu
[01:34.34] Cinta memang tak pasti
[01:42.44] Masih bisa terbagi
[01:47.25] Buktinya kualami
[01:52.73] Kamu mencintai
[01:56.57] Bukan kekasihmu
[02:00.49] Hatimu libatkan yang lain
[02:07.61] Membuat cintamu
[02:13.25] Terbelah jadi dua
[02:16.71] Batinmu libatkan yang lain
[02:22.78] Merasuk hatimu
[02:28.27] Jiwaku rusak karenamu
[02:34.28] Hancur karenamu
[02:38.88] Oleh sikapmu
[02:46.54] Hingga aku tak percaya lagi cinta
[02:52.81] Hatimu libatkan yang lain
[03:00.23] Membuat cintamu
[03:05.90] Terbelah jadi dua
[03:09.23] Batinmu libatkan yang lain
[03:15.14] Merasuk hatimu
[03:20.65] Jiwaku rusak karenamu
[03:28.65] Jiwaku rusak karenamu
[03:37.62] Batinku luka karenamu
[03:52.86] (Hatimu libatkan yang lain)
[04:06.09]$lrc$,
        '{}', 5842850, '17531b4f814dc62a6f00d922d2e4c76f03b42b6bfb2b8dfd016b22ca0b8e754f', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('1786308a-cd6c-533b-9c0a-a8d8d8f6f727', 'Sesi Potret', 'enau', 'Sesi Potret', 243,
        'sesi-potret.mp3', 'sesi-potret.low.mp3', 'sesi-potret.jpg',
        $lrc$[00:13.52] Tahun lalu, berjuta alasanku
[00:19.51] Maaf tak bisa pulang, penghasilanku pas-pasan
[00:25.55] Kali ini sudah lumayan
[00:31.47] Berkat doamu, diijabah Sang Maha Kaya
[00:37.52] Dan tahun ini, ku bisa pulang
[00:43.53] Oleh-oleh sudah di tangan
[00:49.53] Tapi anehnya, bukan kau yang menyambutku
[00:55.01] Oh, ternyata, kau yang lebih dulu pulang
[01:04.57] Ku bertamu ke rumah barumu
[01:10.03] Tak ada kamu
[01:13.03] Hanya papan dan namamu
[01:16.03] Mana ocehan, wewangian khasmu?
[01:21.79] Jarak ini terlalu jauh
[01:24.75] Kalau rindu, aku tak mampu
[01:28.09] Soal ikhlas, ternyata aku masih amatir
[01:33.75] Gengsi menyelimutiku
[01:36.79] Manusia ini kehilanganmu
[02:01.07] Ho-oh-oh-oh
[02:07.78] Sesi potret yang s'lalu kubenci
[02:13.78] Aneh rasanya kau tak di sini
[02:19.50] Susunan barisannya tak sama lagi
[02:23.74] Oh-oh, satu, dua, tiga
[02:29.28] Ini nyata, kau telah pergi
[02:37.57] Ku bertamu ke rumah barumu
[02:42.96] Tak ada kamu
[02:45.71] Hanya papan dan namamu
[02:48.75] Mana ocehan, wewangian khasmu?
[02:54.52] Jarak ini terlalu jauh
[02:57.87] Kalau rindu, aku tak mampu
[03:01.11] Sesal hatiku tak sempat temani kamu
[03:06.36] Harusnya kubisikkan kata ajaib ke telingamu
[03:13.09] Soal ikhlas, ternyata aku masih amatir
[03:18.24] Masih sangat amatir
[03:24.50] Gengsi menyelimutiku
[03:27.66] Manusia ini kehilanganmu
[03:43.06] Kehilanganmu
[03:55.32]$lrc$,
        '{}', 5389018, '1f3531469fb1e4f4a77ec1272fbd1de0d4ae77a56a74a0a0e4b12df8a6eef881', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('f3f3991a-0070-5d87-ac4f-45190262967f', 'Teh Hijau', 'Tulus', 'Teh Hijau', 227,
        'teh-hijau.mp3', 'teh-hijau.low.mp3', 'teh-hijau.jpg',
        $lrc$[00:04.46] Hari-hari berulang
[00:06.76] Misteri lenyap senang
[00:09.16] Ada saran kudengar
[00:11.22] Lebih sering keluar ke alam
[00:13.90] Saran lain kudengar
[00:16.03] Cari hal asing yang menantang
[00:18.66] Keluar dari benteng
[00:20.84] Dari tempatmu yang sekarang
[00:23.79] Ada yang hilang dariku belakangan
[00:28.43] Sedang tak mudah bertemu rasa senang
[00:33.13] Sedang kucari yang jadi pencetusnya
[00:37.94] Mungkin hilangnya atau siklus hidupku
[00:42.70] Mungkin aku sedang tak bisa
[00:46.29] Tak bisa jatuh cinta
[00:48.68] Membuka hati 'tuk apa pun, siapa pun
[00:51.82] Dan mungkin aku memang sedang tak bisa
[00:55.84] Tak bisa jatuh cinta
[00:58.13] Membuka hati 'tuk apa pun, siapa pun
[01:03.91] Ho-oh-uh
[01:06.40] Ho-oh-oh (apa pun, siapa pun)
[01:10.91] Tambah gerak tubuhmu
[01:13.23] Baca buku yang baru
[01:15.67] Ragam saran brilian
[01:17.66] Yang belum kunjung jadi penawar
[01:20.72] Untuk yang hilang dariku belakangan
[01:25.42] Sedang kucoba memahami alurnya
[01:30.19] S'moga segera kutemukan jawaban
[01:34.99] Tapi kini kurayakan hampa ini, oh
[01:39.71] Mungkin aku sedang tak bisa
[01:43.34] Tak bisa jatuh cinta
[01:45.76] Membuka hati 'tuk apa pun, siapa pun
[01:48.97] Dan mungkin aku memang sedang tak bisa
[01:52.80] Tak bisa jatuh cinta
[01:55.13] Membuka hati 'tuk apa pun, siapa pun
[01:58.78] Kulihat mana di kendaliku
[02:01.18] Teh hijau ini yang di tanganku
[02:03.46] Di tengah seram, sedih yang menghantamku, uh-uh
[02:08.24] Lepaslah, lepas kemurunganku
[02:10.64] Hijau kembali jiwa gersangku
[02:12.94] Ambillah, Sayang, sebanyak waktu yang kauperlu
[02:17.87] Mungkin (aku sedang tak bisa) aku sedang tak bisa
[02:21.46] (Tak bisa jatuh cinta) tak bisa jatuh cinta
[02:23.80] (Membuka hati 'tuk apa pun, siapa pun) uh
[02:27.09] Dan mungkin (aku memang) aku sedang tak bisa
[02:30.74] Tak bisa jatuh cinta
[02:33.27] (Membuka hati 'tuk apa pun, siapa pun) ah, ah-ah, ah
[02:36.70] Tanpa itu, tanpanya
[02:41.57] Apa pun yang mungkin hilang itu (sabar, Sayang)
[02:45.99] Mungkin ini siklusnya, sudah garis jalannya
[02:50.41] Esok, esok akan lebih elok
[03:00.28] Dan mungkin aku sedang tak bisa
[03:03.91] Tak bisa jatuh cinta
[03:06.46] Membuka hati 'tuk apa pun, siapa pun
[03:09.75] Dan mungkin (aku memang) aku sedang tak bisa
[03:13.45] Tak bisa jatuh cinta
[03:15.98] Membuka hati 'tuk apa pun, siapa pun
[03:19.27] Dan mungkin aku sedang tak bisa
[03:23.04] Tak bisa jatuh cinta (apa pun, siapa pun)
[03:29.27]$lrc$,
        '{}', 5224900, 'aea680e03857b6fc22558e87a02dfa20feb6d021cf8b3ccbe63edf66b38b6b43', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('8419c9da-cc63-536c-8001-744f0d17c143', 'Jatuh Suka', 'Tulus', 'Jatuh Suka', 238,
        'jatuh-suka.mp3', 'jatuh-suka.low.mp3', 'jatuh-suka.jpg',
        $lrc$[00:11.00] Sungguh, ku tidak memiliki daya
[00:20.18] Di depan harummu
[00:22.14] Sungguh terkunci kata yang tertata
[00:30.79] Di depan ragamu, uh-uh-uh
[00:36.27] 
[00:43.13] Bila kaulihatku tanpa sengaja
[00:52.18] Beginikah surga?
[00:54.31] Bayangkan bila kauajakku bicara
[01:04.36] Ini semua bukan salahmu
[01:09.65] Punya magis perekat yang sekuat itu
[01:14.96] Dari lahir sudah begitu
[01:19.72] Maafkan, aku jatuh suka
[01:27.33] 
[01:36.35] Bila kaulihatku tanpa sengaja, uh-uh
[01:45.63] Beginikah surga?
[01:47.52] Bayangkan bila kauajakku bicara
[01:57.74] Ini semua bukan salahmu
[02:03.00] Punya magis perekat yang sekuat itu
[02:08.30] Dari lahir sudah begitu
[02:13.01] Maafkan, aku jatuh suka
[02:29.42] Bila kau berkenan
[02:33.43] Biarkanku di sampingmu
[02:40.09] Berkuranglah satu jiwa yang sepi
[02:51.08] Ini semua bukan salahmu
[02:56.37] Punya magis perekat yang sekuat itu
[03:01.85] Dari lahir sudah begitu
[03:06.30] Maafkan, oh-uh-uh
[03:12.43] Ini semua bukan salahmu
[03:17.74] Punya magis perekat yang sekuat itu
[03:23.06] Dari lahir sudah begitu
[03:27.79] Maafkan, aku jatuh suka
[03:37.58] Hm-mm
[03:40.73] 
[03:42.90] Aku jatuh suka
[03:45.14]$lrc$,
        '{}', 5385323, '7a84807daaa21e2a65d13a6560547b8c749350203f05e8d6cdbb6fa75d8fa9a3', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('459c171a-90aa-5e35-88be-52f5e991f7ae', 'MMG', 'Naykilla', 'MMG', 191,
        'mmg.mp3', 'mmg.low.mp3', 'mmg.jpg',
        $lrc$[00:15.66] Janjimu Sabtu, katanya mau ketemu
[00:19.55] Kamu buka pintu, sapa kamu dengan manja
[00:23.93] Aku tahu kamu gak bisa nunggu
[00:27.94] Kita berdua pergi ke-
[00:30.50] Tahulah ke mana aja, ya wis, terserah
[00:34.48] Tapi matamu lirik cewek, eh, kok langsung gerah?
[00:39.54] Coba lihat aku, aku paling laku
[00:43.49] Yakin nggak mau? Uh-oh
[00:46.23] Kamu itu my mine gue
[00:50.08] Kamu bukan main-mainan gue
[00:53.91] Kamu buat aku jadi pusing meleleh
[00:57.66] Pilih aku, pilih satu, yang lain enggak boleh
[01:02.55] Jalan-jalan cuma kita berdua
[01:06.46] Mau apa? Aku kasih semua
[01:09.52] Kubuat kamu jadi lupa rumah
[01:13.45] Kamu bisa panggil aku "Mama" (back to the beat, back to start)
[01:18.54] Ini statement, aku yang paling baddie (ah)
[01:22.52] Ini statement, aku cewek yang paling centil (ah)
[01:26.34] Pakai baju pasar, aku masih sabi (ah)
[01:30.20] Buat cewek yang di sana, jangan gampang menyerah
[01:34.10] Kamu bisa juga jadi kayak gua
[01:39.51] Aku cari cara biar dibeliin bunga
[01:43.52] Kasih jeda sampai kamu peka
[01:47.33] Tapi lama-lama kamu yang lebih peka
[01:51.39] Urusin semuanya, ku duduk manis saja
[01:54.48] Kamu itu my mine gue
[01:58.27] Kamu bukan main-mainan gue
[02:02.25] Kamu buat aku jadi pusing meleleh
[02:05.90] Pilih aku, pilih satu, yang lain enggak boleh
[02:10.64] Jalan-jalan cuma kita berdua (hok a, hok e)
[02:14.64] Mau apa? Aku kasih semua
[02:17.86] Kubuat kamu jadi lupa rumah
[02:21.79] Kamu bisa panggil aku "Mama" (back to the beat, back to start)
[02:26.88] Ini statement, aku yang paling baddie (ah)
[02:30.80] Ini statement, aku cewek yang paling centil (ah)
[02:34.79] Pakai baju pasar, aku masih sabi (ah)
[02:38.67] Buat cewek yang di sana, jangan gampang menyerah
[02:42.45] Kamu bisa juga jadi kayak gua
[02:46.49] (Oh, what, Jemsii?)
[02:48.59] (Grr-ha!)
[02:49.73] Yang lain gak boleh, yang lain gak boleh (ah)
[02:53.70] Yang lain gak boleh, yang lain gak boleh (ah)
[02:57.56] Yang lain gak boleh, yang lain gak boleh (ah)
[03:01.49] Yang lain gak boleh, yang lain gak boleh (ah)
[03:07.38]$lrc$,
        '{}', 4343467, '5f1fe5d851c292fb19e18e08de7258520294fa626a34c580eae8cf4d11d305da', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('f76974ec-68c7-5338-8103-654401959e28', 'Kita Lewati Berdua', 'Overnight', 'Kita Lewati Berdua', 240,
        'kita-lewati-berdua.mp3', 'kita-lewati-berdua.low.mp3', 'kita-lewati-berdua.jpg',
        $lrc$[00:25.25] Sepi menerpa
[00:29.81] Selimuti kabut jiwa
[00:36.50] Menjelma dirimu
[00:41.71] Dalam untaian kata rindu
[00:49.83] Semoga jarak yang terbentang ini
[00:56.84] Segera mereda
[01:01.79] Merubah rindu yang meradang ini
[01:08.88] Jadi kabar bahagia
[01:14.38] Di kala hujan turun deras
[01:20.16] Kala rindunya merasuk jiwa
[01:27.31] Tenangkan dirimu, aku bersamamu
[01:32.83] Walau tak kupeluk tubuhmu
[01:38.04] Ataupun saat gelap tiba
[01:43.86] Mungkin hanya lentera intuisimu
[01:50.70] Yang 'kan membawaku
[01:54.09] Membasuh perih di hatimu
[02:03.71] Jangan pergi dulu, oh, Sayang
[02:10.40] Tetap bersamaku
[02:14.76] Ku tahu semua takkan mudah (ku tahu semua takkan mudah)
[02:20.45] Jalannya pun akan panjang (jalannya pun akan panjang)
[02:26.59] Namun, percayalah
[02:29.59] Kita akan lewati berdua
[02:34.23] Di kala hujan turun deras
[02:40.21] Pekatnya badai mungkin terasa
[02:47.17] Tenangkan dirimu, aku bersamamu
[02:52.80] Walau tak kupeluk tubuhmu (peluk aku)
[02:58.08] Ataupun saat gelap tiba
[03:03.89] Mungkin hanya lentera intuisimu
[03:10.65] Yang 'kan membawaku
[03:14.00] Membasuh perih di hatimu
[03:19.22]$lrc$,
        '{}', 5935033, 'ad6f1233fd51b77cb4b45bc6673cf1fd5589041dc1963f61ba7d306b6b5c610d', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('739e6ffc-4ae8-5b60-8615-a55cf92573c3', 'Tabola Bale', 'Silet Open Up', 'Tabola Bale', 306,
        'tabola-bale.mp3', 'tabola-bale.low.mp3', 'tabola-bale.jpg',
        $lrc$[00:02.64] Kaka tabola-bale lia Ade Nona e
[00:07.59] Su makin manyala e, kaka hati susah e
[00:12.27] Dulu denai lah suko mancaliak Uda bakawan
[00:17.38] Raso-raso ko ado, tapi denai diamkan (hei!)
[00:22.38] Lia Ade Nona makin gaga, bikin kaka jadi suka
[00:27.00] Dulu Ade rambu kepang dua, sekarang rambu merah-merah
[00:31.83] Kaka lia Ade tambah manis, pulang rantau dari mana?
[00:36.67] Aduh, Ade Nona, jang talalu pasang gaya depan kaka
[00:41.36] Kaka jadi jatoh e
[00:43.56] Kaka tabola-bale lia Ade Nona e
[00:48.21] Su makin manyala e, kaka hati susah e
[00:52.94] Ade bikin kaka mete, tidur malam bola-bale
[00:57.82] Sejak kaka lia Ade, aduh, Tuhan, ampun e
[01:02.79] 
[01:24.47] Ade lewat lorong depan rumah
[01:26.31] Kaka jadi salting sampe mood berubah
[01:28.55] Semangat tiba-tiba gara-gara Ade Nona
[01:31.08] Ini bidadari Timur siapa yang punya?
[01:33.43] Kaka lacak ko pu nama
[01:35.89] Barang itu tra pake lama
[01:38.25] Langsung tanya di ko pu Mama
[01:40.66] Ternyata Ade Nona, ko pu nama Maimuna
[01:43.21] Eh, Maimuna, eh, lucunya
[01:45.88] Kaka harap bisa satu rumah
[01:48.27] Kalau terima sa pu cinta
[01:50.69] Kaka janji kita langsung nikah
[01:53.11] 
[02:29.01] Ondeh, Uda, janlah baitu bana
[02:31.40] Denai ko indaklah nan sarupo itu
[02:33.72] Dek hanyo takuik mancaliak Uda
[02:36.59] Acok mabuak-mabuakan
[02:38.86] Dulu denai lah suko mancaliak Uda bakawan
[02:43.63] Raso-raso ko ado, tapi denai diamkan
[02:49.03] Ah, wadaw-wadaw, ini anak gaga lai
[02:51.45] Su bale Jawa, tambah bening aja lai
[02:54.00] Gaya semakin beda, bibir merah-merah
[02:56.31] Aduh, Mama, Mama, ini siapa punya anak?
[02:59.84] Dulu masih kici, kici, kici (Nona)
[03:02.00] Sekarang bale Jawa makin cantik (Nona)
[03:04.44] Ko perfect sekali, asli bidadari jatuh dari langit
[03:09.22] Kalau jadi deng Ade, kaka stop bamabo to
[03:12.37] Su pasti kaka ni Ade pu jodoh
[03:14.41] Sumpah ni ja'o sodho, iwa mbodho
[03:17.43] Lia Ade Nona makin gaga, bikin kaka jadi suka
[03:22.12] Dulu Ade rambu kepang dua, sekarang rambu merah-merah
[03:27.03] Kaka lia Ade tambah manis, pulang rantau dari mana?
[03:31.81] Aduh, Ade Nona, jang talalu pasang gaya depan kaka
[03:36.44] Kaka jadi jatoh e
[03:38.88] Kaka tabola-bale lia Ade Nona e
[03:43.50] Su makin manyala e, kaka hati susah e
[03:48.18] Ade bikin kaka mete, tidur malam bola-bale
[03:53.08] Sejak kaka lia Ade, aduh, Tuhan, ampun e
[03:57.85] Ade bikin kaka mete, tidur malam bola-bale
[04:02.44] Sejak kaka lia Ade, aduh, Tuhan, ampun e
[04:07.59]$lrc$,
        '{}', 7583438, '3c35adcfdd540613d8ff7b1fe8c962de91ac7acc79814ce39de52bfb8a60f41d', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('7bda860e-7de3-5e53-b08d-9b2f706a532a', 'Bintang 5', 'Tenxi', 'Bintang 5', 259,
        'bintang-5.mp3', 'bintang-5.low.mp3', 'bintang-5.jpg',
        $lrc$[00:12.24] Oh what Jemsii
[00:13.89] Kau curi-curi pandangan (mmh-mmh)
[00:17.22] Ku tau kamu suka tantangan
[00:20.54] Oh, jangan di tahan-tahan
[00:24.18] Aku tau tipemu yang berandalan
[00:27.15] Jadi jangan komplain soal keadaan
[00:30.83] Bintang 5 tapi ku bukan ancaman
[00:33.63] Aku bukan polisi, ku buat mu angkat tangan
[00:37.69] Jangan buru-buru, kita pelan-pelan
[00:41.55] (Ooh, whoa) Curi-curi pandang
[00:45.35] (Ooh, whoa) Jangan di tahan-tahan
[00:49.37] (Ooh, whoa) Ku bukan ancaman
[00:52.42] (Ooh, whoa) Kita pelan-pelan
[00:56.41] Kau tau caraku (caraku)
[01:00.01] Aku dah gatau waktu
[01:04.14] Dan angkat gelasmu (dan angkat gelasmu)
[01:07.16] Duduklah di sebelahku (ah, ah, ah, ah)
[01:11.82] Jangan kaku-kaku (ah, ah, ah, ah)
[01:14.62] Ku buatmu terpaku (ah, ah, ah, ah)
[01:18.03] Semua peraturan
[01:20.01] Sudah ngga berlaku
[01:22.97] Jadi jangan komplain soal keadaan
[01:26.52] Bintang 5 tapi ku bukan ancaman
[01:29.73] Aku bukan polisi, ku buatmu angkat tangan
[01:33.73] Jangan buru-buru, kita pelan-pelan
[01:37.28] (Ooh, whoa) Curi-curi pandang
[01:40.75] (Ooh, whoa) Jangan di tahan-tahan
[01:44.79] (Ooh, whoa) Ku bukan ancaman
[01:47.64] (Ooh, whoa) Kita pelan-pelan
[01:51.90] 
[02:38.40] (Oh what Jemsii)
[02:39.87] Ah, ah, ah, ah
[02:43.98] Mmh, ah, mmh-mmh
[02:50.19] (Ooh-ooh)
[02:54.21] (Ooh-ooh)
[02:55.73] Ah, hanya tubuhmu masih mengingatkanku
[03:01.77] Akan semua hal yang membuatku rindu
[03:05.66] Kan ku buka gerbang
[03:07.36] Tunggu kamu datang, huh, huh, huh, huh
[03:11.61] Yang ku mau nanti
[03:13.84] Kau tau kau my favorite girl
[03:16.02] Dan paling penting
[03:17.77] You know kalau ku bujuk first
[03:20.11] Karena ku saling melengkapi apa yang kurang
[03:24.55] Kamu memang curang, lempar ku ke jurang
[03:29.88] Candu eh, candu eh, candu eh, mmh-mmh
[03:38.23] Candu eh, candu eh, candu eh, mmh-mmh
[03:45.69]$lrc$,
        '{}', 5975132, '80cdf52f0caa5642379326cd1dcbc7560507de47b541c3ab459eed02e431e9ec', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('5abcbaa2-9d78-5d90-9497-466f19be8d67', 'Kota Ini Tak Sama Tanpamu', 'Nadhif Basalamah', 'Kota Ini Tak Sama Tanpamu', 280,
        'kota-ini-tak-sama-tanpamu.mp3', 'kota-ini-tak-sama-tanpamu.low.mp3', 'kota-ini-tak-sama-tanpamu.jpg',
        $lrc$[00:14.38] Perjalanan melintasi kota ini
[00:26.43] Dua langit, dua hari kau temani aku di sini
[00:38.77] Jatuh cinta memang manis
[00:44.66] Tak mau waktu ini habis
[00:50.02] Penuhilah hati ini, tak lagi sendiri
[01:01.40] Oh, dengannya, dengan dia langkahku sempurna
[01:14.44] Jatuh cinta memang manis
[01:20.32] Apalagi ada kamu disini
[01:25.57] Genggam tanganku, sayang
[01:31.33] Kota ini tak sama tanpamu
[01:36.53] Masih rasa ingin lagi habiskan waktu disini
[01:42.35] Mungkin tiga atau empat hari lagi
[01:55.13] Penuhilah rencanamu bersamaku lagi
[02:06.09] Oh, denganmu terasa cepat berlalu
[02:10.40] Belum puas, ingin lebih tahu jalanan kotamu
[02:19.69] Jatuh cinta memang manis
[02:25.46] Apalagi ada kamu disini
[02:30.77] Genggam tanganku, sayang
[02:36.13] Kota ini tak sama tanpamu
[02:41.84] Masih rasa ingin lagi habiskan waktu disini
[02:47.54] Mungkin tiga atau empat hari lagi
[02:55.11] 
[03:20.93] Genggam tanganku, sayang
[03:26.67] Kota ini tak sama tanpamu
[03:32.18] Masih rasa ingin lagi habiskan waktu disini
[03:38.00] Mungkin tiga atau empat hari lagi
[03:45.35] Genggam tanganku, sayang
[03:50.00] Kota ini tak sama tanpamu
[03:55.58] Masih rasa ingin lagi habiskan waktu disini
[04:01.37] Mungkin tiga atau empat hari lagi
[04:07.88] Oh-oh-oh
[04:10.68] Atau mungkin selamanya
[04:13.44] Rumahku hanyalah kita
[04:16.40] Kau dan aku sempurna dimana-mana
[04:26.84]$lrc$,
        '{}', 6615978, '4c8c63ef5ed77e81ae1ecd1227511bf625c0a951254ea07f30e040ce27bfc463', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('bfb75aff-0869-5e37-aff0-d2c8b0bb1b56', 'Negoro Angin', 'Denny Caknan', 'Negoro Angin', 313,
        'negoro-angin.mp3', 'negoro-angin.low.mp3', 'negoro-angin.jpg',
        $lrc$[00:17.81] Tak tempuh sewelas sewu kilometer
[00:24.07] Nyusul awakmu
[00:27.30] Sing nate janji mulih ning aku
[00:33.20] Sak wise rampungke urusanmu
[00:44.70] Tak tekad tekadke
[00:48.44] Masio ora tahu ngalami adem mines siji
[00:56.20] Mosok ra ditemoni
[01:00.02] Nekat ku mung pengin niliki
[01:11.64] Kepisah benua negoro angin
[01:19.22] Nggayuh tresnamu rasane wes ra mungkin
[01:26.39] Wes bedo semenjak jarak teko
[01:32.92] Tiyang sing mbiyen tak kenal
[01:37.03] Dadi wong liyo
[01:42.31] Ternyata LDR pahit tenan
[01:49.98] Mboten seindah kembang tulip ning taman
[01:57.32] Goblokku isih sayang awakmu
[02:03.77] Ngertio ra sudi ngancani jaman susahmu
[02:28.17] Isih kebayang bayang
[02:32.11] Isih dadi kenangan
[02:36.48] Bekas ambu rangkulanmu
[02:40.22] Wangine isih neng atiku
[02:46.79] Isih tak kangeni
[02:50.63] Isih tak tunggoni
[02:54.49] Isih terus tak tangisi
[03:00.03] (Isih tak kangeni)
[03:03.73] (Isih tak tunggoni)
[03:07.59] (Isih tak tangisi)
[03:10.41] (Kenangan sing wingi)
[03:15.33] (Isih tak tangisi)
[03:16.76] Isih tak kangeni
[03:19.16] (Isih tak tunggoni)
[03:20.71] Isih tak tangisi
[03:23.05] (Isih tak tangisi)
[03:25.95] Kenangan sing wingi
[03:31.29] Mabur duwur melayang layang
[03:37.43] Terbang di atas awan
[03:41.26] Ingin melepas
[03:44.65] Rindu sayang
[03:52.85] Kepisah benua negoro angin
[04:00.50] Nggayuh tresnamu rasane wes ra mungkin
[04:07.75] Wes bedo semenjak jarak teko
[04:14.42] Tiyang sing mbiyen tak kenal
[04:18.23] Dadi wong liyo
[04:23.38] Ternyata LDR pahit tenan
[04:31.29] Mboten seindah kembang tulip ning taman
[04:38.45] Goblokku isih sayang awakmu
[04:45.03] Ngertio ra sudi ngancani jaman susahmu
[04:57.72] Goblokku isih sayang awakmu..$lrc$,
        '{}', 7165989, 'e2a72cbba048becaed55db1dfb76e27715fab6cd2da78f98a33b51971467de25', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('0a598b2e-bc4c-5bc9-a040-41f0e676da9b', 'Kok Masih Rindu', 'Mingse', 'Kok Masih Rindu', 162,
        'kok-masih-rindu.mp3', 'kok-masih-rindu.low.mp3', 'kok-masih-rindu.jpg',
        $lrc$[00:10.99]Pagi ku cari kamu, malam juga begitu
[00:15.12]Ku tak pernah tahu segila itu
[00:17.32]Aku masih juga merindu tanpa ku malu-malu
[00:23.58]Ternyata aku
[00:24.89]Aduh, enggak mau jauh, jauh dari kamu
[00:29.31]Aduh, enggak kuat aku dibebani rindu
[00:33.60]Enggak mau kalau enggak ada kamu
[00:38.26]Cinta-cintaanku nilai sepuluh
[00:41.43]Ka-kamu buat candu, ka-kamu yang kutunggu
[00:45.77]Tetap rindu walau terus bertemu
[00:49.13]Tu-tujuh hari seminggu masih enggak cukup waktu
[00:53.95]Tiap detik masih merindukanmu, oh-oh
[01:00.42]
[01:16.05]Nama jadi nadaku, lirikanmu jadi lirikku
[01:19.98]Pusing kepala, aku tergila-gila
[01:23.37]Karena candamu udah jadi canduku
[01:26.27]Seribu lagu hanya untukmu
[01:28.28]Satu, tiga, empat, lima, senyumanmu enggak ada dua
[01:31.76]Gak ada tikang, gak ada lima, lewat empat tiada di rumah
[01:36.03]Satu-satunya aku yang punya, dua-duaan sepanjang masa
[01:39.91]Boleh waktumu kuminta? Sejam lebih selamanya
[01:44.05]Masih kurang sejujurnya (aduh, aduh)
[01:47.34]Aduh, enggak mau jauh, jauh dari kamu
[01:52.08]Aduh, enggak kuat aku dibebani rindu
[01:56.25]Enggak mau kalau enggak ada kamu
[02:00.79]Cinta-cintaanku nilai sepuluh
[02:03.93]Ka-kamu buat candu, ka-kamu yang kutunggu
[02:08.38]Tetap rindu walau terus bertemu
[02:12.04]Tu-tujuh hari seminggu masih enggak cukup waktu
[02:16.69]Tiap detik masih merindukanmu (this is Akbar Chalay), oh-oh
[02:22.16](Masih rindu, kok, kok masih rindu?)
[02:25.44](Kok, kok, kok masih rindu? Kok, kok masih rindu?)
[02:28.88]Aku masih rindu
[02:30.48](Masih rindu, kok, kok masih rindu?)
[02:33.75](Kok, kok, kok masih rindu? Kok, kok masih-)
[02:37.16]Aku masih rindu
[02:41.57]$lrc$,
        '{}', 3777045, '2672f61aef58d66308cc3506ef38847ed3d8d8894c8d00c0a8a726dd07d4003a', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('d0163cd9-b54b-51e6-9038-9fbf1f55ece0', 'Birds Call Your Name', 'Nicole Rossi', 'Birds Call Your Name', 193,
        'birds-call-your-name.mp3', 'birds-call-your-name.low.mp3', 'birds-call-your-name.jpg',
        $lrc$[00:02.86] Ha-ah
[00:07.52] Ha-ah
[00:19.97] And we both have passed our first crush
[00:25.22] Both have done the same mistakes
[00:29.96] Everything has come to this
[00:34.60] Wish you would feel the same
[00:38.57] And I hope and I pray and I sing and sing
[00:43.13] And the birds call your name, you were in my dreams
[00:48.06] Every time I see you smile, you gave me butterflies
[00:56.76] And I hope and I pray and I sing and sing
[01:01.31] And the birds call your name, you were in my dreams
[01:06.49] Every time I see you smile, you gave me butterflies
[01:17.53] And that's why I can't ever let you go out of my life
[01:26.92] You don't know the feeling that I get, oh no
[01:34.47] If you're beside me, boy
[01:37.23] 
[01:53.52] And I hope and I pray and I sing and sing
[01:58.33] And the birds call your name, you were in my dreams
[02:03.44] Every time I see you smile, you gave me butterflies
[02:12.13] And I hope and I pray and I sing and sing
[02:16.90] And the birds call your name, you were in my dreams
[02:21.80] Every time I see you smile, you gave me butterflies
[02:32.89] And that's why I can't ever let you go out of my life
[02:42.26] You don't know the feeling that I get, oh no
[02:50.06] If you're beside me, boy
[02:52.13] We passed our first crush
[02:56.04] Both have done the same mistakes
[03:00.84] Everything has come to this
[03:05.32] Wish you would feel the same
[03:09.07]$lrc$,
        '{}', 3846573, '696e261e4a5df388960c81d73b45a8619d6eda38a2e6e54817eec55ebd0e03fa', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('5385c1a4-30e5-5128-84c5-2f5f5a8a2a53', 'Masing-Masing', 'Ade Govinda', 'Masing-Masing', 234,
        'masing-masing.mp3', 'masing-masing.low.mp3', 'masing-masing.jpg',
        $lrc$[00:00.28] Tapi aku letih juga
[00:08.22] Lebih baik kita masing-masing
[00:16.81] Pernah sesayang itu, pernah
[00:22.32] Pernah secinta itu, pernah
[00:30.05] Pernah sedalam itu, tapi itu dulu
[00:38.97] Sebelum ada hati lain
[00:44.26] 
[00:47.22] Pernah berjuang, itu pernah
[00:52.62] Pernah terjatuh, juga pernah
[01:00.13] Pernah bersama kita, tapi itu dulu
[01:08.61] Pada akhirnya pisah juga
[01:14.78] Aku tak kauanggap ada cerita
[01:22.32] Aku tak kauanggap ada derita
[01:28.63] Tapi kamu berlaku bagai pemilik ragaku
[01:35.94] Tapi aku letih juga
[01:42.78] Lebih baik kita masing-masing
[01:49.70] 
[01:53.75] Pernah sesakit ini, pernah
[01:59.37] 
[02:01.99] Tapi kamu yang paling sakit
[02:08.94] Walau rasaku ini sakit tak berdarah
[02:16.79] Apa rasanya jadi aku?
[02:22.87] Aku tak kauanggap ada cerita
[02:29.68] Aku tak kauanggap ada derita
[02:37.29] Tapi kamu berlaku bagai pemilik ragaku
[02:44.30] Tapi aku letih juga
[02:51.34] Aku tak kauanggap ada cerita
[02:58.47] Aku tak kauanggap ada derita
[03:05.77] Tapi kamu berlaku bagai pemilik ragaku
[03:12.86] Tapi aku letih juga
[03:19.32] Lebih baik kita masing-masing
[03:27.24] Tapi aku letih juga
[03:33.73] Lebih baik kita masing-masing
[03:40.37]$lrc$,
        '{}', 5283164, '7ac04897da760f10b6d204107e92f03734fe05655e32e4272daa0c7cac4fc0ea', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('315b1a5f-97ef-5009-9792-bb1c392c9fb3', 'Stop The Wedding', 'Ashe', 'Stop The Wedding', 208,
        'stop-the-wedding.mp3', 'stop-the-wedding.low.mp3', 'stop-the-wedding.jpg',
        $lrc$[00:14.68]I found a secret note, "Burn after reading this"
[00:18.60]It's supernatural, the feeling's sinking in
[00:21.58]This isn't cold feet, these aren't fireworks
[00:24.98]The sky is menacing and that's an iceberg
[00:28.35]He thinks he's velvet smooth
[00:30.44]I've fallen for the act
[00:31.99]I'm in the other room and seeing through the cracks
[00:35.64]The voices in my head are screaming, "No! Don't!"
[00:36.89]You don't have to waste your night
[00:47.29]And wear your heart out
[00:49.15]The warning signs are flashing now
[00:52.02]Stop the wedding! (Ah-ah)
[00:56.42]Stop the wedding! (Ah-ah)
[00:59.64]Even though the table's set
[01:02.78]The guests are waiting
[01:04.24]You can burn the dress, and run away
[01:06.68]Stop the wedding! (Ah-ah)
[01:11.34]Stop the wedding! (Ah-ah)
[01:13.84]You've been such a good girl
[01:17.39]Talking like you should, girl
[01:20.99]Keep avoiding disappointing in your white satin heels
[01:25.65]But you know how you really feel
[01:28.24]You don't have to waste your night
[01:30.71]And wear your heart out
[01:32.53]The warning signs are flashing now
[01:35.56]Stop the wedding! (Ah-ah)
[01:39.05]Stop the wedding! (Ah-ah)
[01:42.45]Even though the table's set
[01:45.20]The guests are waiting
[01:46.96]You can burn the dress and run away
[01:49.80]Stop the wedding! (Ah-ah)
[01:52.79]Stop the wedding! (Ah-ah)
[02:01.06](Ah-ah, ah-ah)
[02:04.68](Ah-ah, ah-ah)
[02:12.77]Stop the wedding
[02:14.63]Stop the wedding
[02:16.42]If your heart is dreading
[02:17.97]Hands are sweating
[02:19.77]While the sun is setting
[02:21.64]You'll be getting out
[02:26.56]Stop the wedding
[02:28.11]Stop the wedding
[02:29.66]If your heart is dreading
[02:31.58]Hands are sweating
[02:33.26]While the sun is setting
[02:34.85]You'll be gettin' out
[02:41.73]You don't have to waste your life
[02:44.54]And wear your heart out
[02:46.80]The warning signs are flashing now
[02:50.28]Stop the wedding! (Ah-ah)
[02:54.64]Stop the wedding!
[02:59.09]Your heart was set on never breaking
[03:01.73]You can burn the dress, and run away
[03:04.78]Stop the wedding! (Ah-ah)
[03:07.91]Stop the wedding! (Ah-ah)
[03:11.46]Stop the wedding!
[03:13.95]Only you can stop the wedding (stop the wedding)
[03:15.96]Ah-ah (stop the wedding)
[03:18.12]Only you can (stop the wedding)$lrc$,
        '{}', 4633826, 'e7b0b8e755c16fc81ecc1794e0286d5e822e248906bcf5c54f6c8a9f8f612384', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('c96d1b39-30bb-5d4e-b385-ba616dc7ed04', 'Die On This Hill', 'Sienna Spiro', 'Die On This Hill', 214,
        'die-on-this-hill.mp3', 'die-on-this-hill.low.mp3', 'die-on-this-hill.jpg',
        $lrc$[00:16.19] Got me to stay, said that you need me
[00:21.89] Stop 'cause these words don't have a meaning
[00:27.35] No, they don't, at least not to me
[00:33.74] There'll be a day I'll be more creative
[00:39.21] A poetic way to say I'm not leaving
[00:44.43] To the world, not to your face, hm
[00:54.16] I'll take my pride, stand here for you
[00:59.75] No, I'm not blind, just seeing it through
[01:05.65] You take my life just for the thrill
[01:11.51] I'll take tonight and die on this hill
[01:17.86] I always will
[01:26.00] I know that I look stubborn and patient
[01:31.79] But you wrote the book, I just took a page out
[01:37.26] To be loved, to be loved and nothing more
[01:43.58] And you kept your word, do you want a medal?
[01:49.17] The way that someone leaves this world is all just levels
[01:54.42] Tell me now, oh, tell me now
[02:03.62] I'll take my pride, stand here for you
[02:09.67] No, I'm not blind, just seeing it through
[02:15.56] You take my life just for the thrill
[02:21.44] I'll take tonight and die on this hill
[02:27.86] I always will
[02:33.51] I'll be here the whole night
[02:36.27] I'll be here 'cause I care
[02:39.18] Yeah, I know you don't care
[02:41.76] I know nothing could matter
[02:45.35] God, I wish something mattered to you
[02:53.63] I'll take my pride, stand here for you
[02:59.24] No, I'm not blind, just seeing it through
[03:05.20] You take my life just for the thrill
[03:10.98] Well, I'll take tonight and die on this hill
[03:17.64] I always, always, I always will
[03:33.89]$lrc$,
        '{}', 4411603, '81800d388586bb6fd0c11c561e5d4ef5b3f8df2e8416a60cbe0626d9a03b0d6c', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('71ed16af-c0b7-5740-b961-e80615641e71', 'rollerblade', 'no na', 'rollerblade', 114,
        'rollerblade.mp3', 'rollerblade.low.mp3', 'rollerblade.jpg',
        $lrc$[00:00.23] Ring-a-ding-ding like a gamelan
[00:02.43] And it ain't a big thing, I'm the number one
[00:03.93] Gamelan, gamelan, gamelan
[00:06.18] Gamelan, gamelan, gamelan
[00:08.43] Gamelan, gamelan, gamelan
[00:10.61] Gamelan, gamelan
[00:12.13] Aye, mari bergoyang
[00:14.34] Island girl from Indonesia
[00:16.49] Body bombastic, bust the speaker
[00:18.68] Demonstration, I'm the teacher
[00:21.06] Simon says, "Follow the leader
[00:22.90] Rollerblade, rollerblade, rollerblade, rollerblade
[00:27.54] Ah, udah siap belom? Yok!
[00:30.67] Jalan-jalan dengan sepatu rodaku
[00:32.87] Kiri-kanan ikuti irama lagu
[00:35.06] Semua mata hanya tertuju padaku
[00:37.44] Terbiasa dari dulu
[00:39.55] Boy, stop, hit 'em with the red light
[00:41.74] Hot walk, swerve on 'em, I just might
[00:43.80] Ride on my dump truck, my girls fuck it up
[00:46.27] Gas on the pedal, like "grrah, grrah, grrah"
[00:48.67] On my roller, on my roll-
[00:50.92] On my roller, on my rollerblades
[00:53.09] Blade, blade, blade, blade, blade, blade
[00:56.66] On my rollerblades
[00:57.62] Blade, blade, blade, blade, blade, blade
[01:01.14] On my rollerblades
[01:04.82] You wanna berdansa? Jangan ragu-ragu
[01:07.17] Put me in the center, the center of the room
[01:09.29] Jedag-jedug, tiga, dua, satu
[01:11.59] I set the mood like, "Who the fuck are you?"
[01:13.69] Wheels on my shoes, so fresh, so baru
[01:15.62] I'm a crazy girl, Senin, Selasa, Rabu
[01:17.93] Every day of the week, so keren, so asyik
[01:20.19] Semua laki-laki, I'll make 'em freak, freak, freak
[01:22.85] On my roller, on my roll-
[01:25.15] On my roller, on my rollerblades
[01:27.11] Blade, blade, blade, blade, blade, blade
[01:30.99] On my rollerblades
[01:31.82] Blade, blade, blade, blade, blade, blade
[01:35.49] On my rollerblades
[01:36.46] Blade, blade, blade, blade, blade, blade
[01:39.92] On my rollerblades
[01:40.91] Blade, blade, blade, blade, blade, blade, blade
[01:45.53]$lrc$,
        '{}', 2630582, '2661f8a2bbfec7e5a92d78f34b9f5e770fa842bdbaa81cad2fa429ce6cc0cd79', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('8954672d-5cb3-5fef-ad06-f378a5421bc0', 'The One That Got Away', 'Katy Perry', 'Teenage Dream', 261,
        'the-one-that-got-away.mp3', 'the-one-that-got-away.low.mp3', 'the-one-that-got-away.jpg',
        $lrc$[00:13.04] Summer after high school when we first met
[00:16.84] We'd make out in your Mustang to Radiohead
[00:20.58] And on my 18th birthday we got matching tattoos
[00:28.54] Used to steal your parents' liquor and climb to the roof
[00:33.21] Talk about our future like we had a clue
[00:37.57] Never planned that one day I'd be losing you
[00:43.82] In another life
[00:48.02] I would be your girl
[00:51.74] We'd keep all our promises
[00:55.86] Be us against the world
[01:00.57] In another life
[01:04.39] I would make you stay
[01:08.39] So I don't have to say you were
[01:12.52] The one that got away
[01:16.72] The one that got away
[01:23.38] I was June and you were my Johnny Cash
[01:27.48] Never one without the other, we made a pact
[01:31.60] Sometimes when I miss you I put those records on (whoa)
[01:40.30] Someone said you had your tattoo removed
[01:44.26] Saw you downtown singing the blues
[01:48.33] It's time to face the music, I'm no longer your muse
[01:55.36] But in another life
[01:59.02] I would be your girl
[02:03.25] We'd keep all our promises
[02:07.05] Be us against the world
[02:11.58] In another life
[02:15.98] I would make you stay
[02:19.67] So I don't have to say you were
[02:23.77] The one that got away
[02:27.86] The one that got away
[02:30.72] The one
[02:31.01] The one
[02:31.35] The one
[02:31.74] The one that got away
[02:31.99] All this money can't buy me a time machine, no
[02:40.16] Can't replace you with a million rings, no
[02:48.89] I should've told you what you meant to me (whoa)
[02:57.22] 'Cause now I pay the price
[03:01.58] In another life
[03:05.93] I would be your girl
[03:09.78] We'd keep all our promises
[03:16.05] Be us against the world
[03:17.23] In another life
[03:17.97] I would make you stay
[03:18.67] So I don't have to say you were
[03:22.85] The one that got away
[03:23.46] The one that got away
[03:24.16] The one (the one)
[03:24.75] The one (the one)
[03:25.36] The one (the one)
[03:25.92] In another life
[03:26.49] I would make you stay
[03:27.03] So I don't have to say you were
[03:27.55] The one that got away
[03:28.14] The one that got away
[03:28.88]$lrc$,
        '{}', 6094395, '5b3a8257707834029b90fea2ad04986a930948e5a19a3df7c24105d184a64648', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('e8e92fba-7652-5ae1-b3ef-6f2008c30b4a', 'Boom Clap', 'Charli xcx', 'Sucker', 170,
        'boom-clap.mp3', 'boom-clap.low.mp3', 'boom-clap.jpg',
        $lrc$[00:00.15] Boom, boom, boom, clap
[00:04.06] 
[00:13.34] You're picture-perfect blue
[00:16.01] Sunbathing under the moon
[00:18.45] Stars shining as your bones illuminate
[00:23.50] First kiss just like a drug
[00:26.48] Under your influence
[00:28.76] You take me over, you're the magic in my veins
[00:32.18] This must be love
[00:34.04] Boom clap, the sound of my heart
[00:36.18] The beat goes on and on and on and on and
[00:39.02] Boom clap, you make me feel good
[00:41.35] Come on to me, come on to me now
[00:44.26] Boom clap, the sound of my heart
[00:46.61] The beat goes on and on and on and on and
[00:49.65] Boom clap, you make me feel good
[00:51.85] Come on to me, come on to me now
[00:56.80] 
[01:00.23] No silver or no gold
[01:03.08] Could dress me up so good
[01:05.54] You're the glitter in the darkness of my world
[01:10.69] Just tell me what to do
[01:13.12] I'll fall right into you
[01:15.74] We're going under cast the spell, just say the word
[01:19.08] I feel your love
[01:20.95] Boom clap, the sound of my heart
[01:23.13] The beat goes on and on and on and on and
[01:26.13] Boom clap, you make me feel good
[01:28.58] Come on to me, come on to me now
[01:31.45] Boom clap, the sound of my heart
[01:33.65] The beat goes on and on and on and on and
[01:36.57] Boom clap, you make me feel good
[01:38.72] Come on to me, come on to me now
[01:43.71] Like you are the light and I will follow
[01:49.01] You let me lose my shadow
[01:54.34] You are the sun, the glowing halo
[01:58.86] And you keep burning me up with all your love, uh
[02:02.62] Boom clap, the sound of my heart
[02:04.92] The beat goes on and on and on and on and
[02:07.73] Boom clap, you make me feel good
[02:10.11] Come on to me, come on to me now
[02:13.27] Boom clap, the sound of my heart
[02:15.42] The beat goes on and on and on and on and
[02:18.33] Boom clap, you make me feel good
[02:20.64] Come on to me, come on to me now
[02:23.48] Boom clap, the sound of my heart
[02:25.85] The beat goes on and on and on and on and
[02:28.70] Boom clap, you make me feel good
[02:31.04] Come on to me, come on to me now
[02:34.20] Boom clap, the sound of my heart
[02:36.18] The beat goes on and on and on and on and
[02:39.18] Boom clap, you make me feel good
[02:41.48] Come on to me, come on to me now
[02:43.97]$lrc$,
        '{}', 3782026, 'a5846a4a3efce7084823d926d333bb86561279ee978d2842c8b57bffc393330f', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('42e16343-4cf8-57fb-bdcc-84a76a35f001', 'Shape of My Heart', 'Backstreet Boys', 'Black & Blue', 229,
        'shape-of-my-heart.mp3', 'shape-of-my-heart.low.mp3', 'shape-of-my-heart.jpg',
        $lrc$[00:04.16] Hmm
[00:07.28] Yeah, yeah
[00:10.27] Baby, please try to forgive me
[00:18.21] 
[00:20.26] Stay here, don't put out the glow
[00:27.45] 
[00:30.27] Hold me now, don't bother
[00:34.36] If every minute, it makes me weaker
[00:38.72] You can save me from the man that I've become, oh yeah
[00:48.81] Looking back on the things I've done
[00:53.85] I was tryin' to be someone
[00:58.24] I played my part, kept you in the dark
[01:04.29] Now let me show you the shape of my heart
[01:12.65] Sadness is beautiful
[01:17.39] Loneliness, that's tragical
[01:21.92] So help me, I can't win this war, oh no
[01:32.68] Touch me now, don't bother
[01:36.73] If every second, it makes me weaker
[01:41.08] You can save me from the man I've become
[01:51.45] Looking back on the things I've done
[01:56.13] I was tryin' to be someone
[02:00.67] I played my part, kept you in the dark
[02:06.57] Now let me show you the shape of my heart
[02:13.35] I'm here with my confession
[02:18.06] Got nothing to hide no more
[02:22.06] I don't know where to start
[02:26.85] But to show you the shape of my heart
[02:37.67] I'm lookin' back on things I've done
[02:43.02] I never wanna play the same old part
[02:48.49] Keep you in the dark (keep you in the dark)
[02:52.83] Now let me show you the shape of my heart
[02:57.15] Looking back on the things I've done
[03:01.14] I was trying to be someone (trying to be someone)
[03:06.08] Played my part, kept you in the dark
[03:11.63] Now let me show you the shape of my heart
[03:17.32] Looking back on the things I've done
[03:21.14] I was tryin' to be someone
[03:25.80] Played my part, kept you in the dark
[03:31.68] Now let me show you the shape of
[03:32.54] 
[03:37.37] Show you the shape of my heart
[03:46.44]$lrc$,
        '{}', 5140245, '5fe1b83b1ab2e181d43475253bee76f51362ce122211ca542b74a3a60f1aee30', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('d4cf6c99-18d5-592b-8031-ff2906a45feb', 'drop dead', 'Olivia Rodrigo', 'drop dead', 225,
        'drop-dead.mp3', 'drop-dead.low.mp3', 'drop-dead.jpg',
        $lrc$[00:01.25] 
[00:15.93] I know that the bar closes at 11
[00:23.42] I hope you never finish that beer
[00:30.79] You know all the words to “Just Like Heaven”
[00:36.23] And I know why he wrote them
[00:38.93] Now that you’re standing right here
[00:44.74] Ohh
[00:45.64] One night I was bored in bed
[00:48.94] And stalked you on the internet
[00:52.72] It’s feminine intuition
[00:56.22] ‘Cuz I always had a vision of us standing like this
[01:00.12] All pressed up in the bathroom line
[01:03.66] You’re looking like an angel on the walls of Versailles
[01:07.41] The most alive I’ve ever been
[01:11.22] But kiss me and I might drop dead
[01:15.67] 
[01:22.66] And I feel like I might throw up
[01:24.40] Left hook, right punch to the gut
[01:26.34] You’re so so pretty boy
[01:27.73] I’m paranoid I made you up
[01:29.84] Yeah I’d love it if you walked me home
[01:31.78] If you promised we could go real slow
[01:33.78] ‘Cuz I got chewing gum
[01:35.27] And a bunch of stuff I’d like to know
[01:36.93] Like, have you ever been to Japan?
[01:38.96] Or taken that Eurostar to France?
[01:40.96] I’ve been dropping hints all night
[01:42.34] That I’d love it if you held my hand, goddamn
[01:44.80] And then maybe we could make-makeout
[01:46.57] Clothes off and fall to the ground
[01:48.29] Let’s go steady
[01:49.14] Let’s go out
[01:50.06] And tell the whole damn world how
[01:51.95] One night I was bored in bed
[01:55.16] And stalked you on the internet
[01:58.86] It’s feminine intuition
[02:02.48] ‘Cuz I always had a vision of us standing like this
[02:06.23] All pressed up in the bathroom line
[02:09.85] You’re looking like an angel on the walls of Versailles
[02:13.61] The most alive I’ve ever been
[02:17.31] But kiss me and I might
[02:21.47] Pisces and a Gemini
[02:24.71] But I think we might go really nice together
[02:28.69] If you let me stay the night
[02:32.04] Well I think I might just have to stay forever
[02:36.20] Pisces and a Gemini
[02:39.43] But I think we might go really nice together
[02:43.49] If you let me stay the night
[02:46.79] Well I think I might just have to stay forever
[02:51.95] 
[03:04.62] Ohh
[03:05.78] One night I was bored in bed
[03:09.10] And stalked you on the internet
[03:12.86] It’s feminine intuition
[03:16.42] ‘Cuz I always had a vision of us standing like this
[03:20.22] All pressed up in the bathroom line
[03:23.85] You’re looking like an angel on the walls of Versailles
[03:27.72] The most alive I’ve ever been
[03:31.01] But kiss me and I might
[03:34.99] Kiss me and I might
[03:38.99] Kiss me and I might drop dead
[03:44.07]$lrc$,
        '{}', 4961103, '1cb25134b56e3f3b4b2b75040c7672c0b3610bf556b699c663d20322b3ef4c4b', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('682e242e-29fa-5329-a561-e894baa108bb', 'The Fate of Ophelia', 'Taylor Swift', 'The Life of a Showgirl', 227,
        'the-fate-of-ophelia.mp3', 'the-fate-of-ophelia.low.mp3', 'the-fate-of-ophelia.jpg',
        $lrc$[00:10.95] I heard you calling on the megaphone
[00:15.13] You wanna see me all alone
[00:20.97] As legend has it, you
[00:22.89] Are quite the pyro
[00:24.88] You light the match to watch it blow
[00:28.77] And if you'd never come for me
[00:32.61] I might've drowned in the melancholy
[00:36.52] I swore my loyalty to me, myself, and I (Me, myself, I)
[00:41.00] Right before you lit my sky up
[00:45.52] 
[00:46.80] All that time, I sat alone in my tower
[00:49.84] You were just honing your powers
[00:51.77] Now I can see it all (See it all)
[00:56.55] Late one night, you dug me out of my grave and
[00:59.49] Saved my heart from the fate of
[01:01.93] Ophelia (Ophelia)
[01:05.40] Keep it one hundred
[01:06.93] On the land, the sea, the sky (Land, sea)
[01:09.60] Pledge allegiance to your hands
[01:11.68] Your team, your vibes
[01:13.52] Don't care where the hell you been (Been)
[01:15.42] 'Cause now, you're mine (Now)
[01:17.13] It's 'bout to be the sleepless night
[01:19.09] You've been dreaming of
[01:22.23] The fate of Ophelia
[01:24.83] 
[01:26.82] The eldest daughter of a nobleman
[01:30.50] Ophelia lived in fantasy
[01:35.94] But love was a cold bed full of scorpions
[01:40.14] The venom stole her sanity
[01:44.18] And if you'd never come for me (Come for me)
[01:48.02] I might've lingered in purgatory
[01:51.74] You wrap around me like a chain, a crown, a vine (Chain, crown, vine)
[01:56.26] Pulling me into the fire
[02:01.66] 
[02:02.42] All that time, I sat alone in my tower
[02:05.26] You were just honing your powers
[02:07.22] Now I can see it all (See it all)
[02:12.02] Late one night, you dug me out of my grave and
[02:14.94] Saved my heart from the fate of
[02:17.11] Ophelia (Ophelia)
[02:21.03] Keep it one hundred
[02:22.43] On the land, the sea, the sky (Land, sea)
[02:25.01] Pledge allegiance to your hands
[02:27.10] Your team, your vibes
[02:28.75] Don't care where the hell you been (Been)
[02:30.90] 'Cause now, you're mine (Now)
[02:32.59] It's 'bout to be the sleepless night
[02:34.55] You've been dreaming of
[02:37.70] The fate of Ophelia
[02:39.70] 
[02:39.75] 'Tis locked inside my memory
[02:41.78] And only you possess the key
[02:43.62] No longer drowning and deceived
[02:45.57] All because you came for me
[02:47.61] Locked inside my memory
[02:49.45] And only you possess the key
[02:51.32] No longer drowning and deceived
[02:53.33] All because you came for me
[02:57.70] 
[02:58.53] All that time, I sat alone in my tower
[03:01.33] You were just honing your powers
[03:03.28] Now I can see it all (I can see it all)
[03:08.03] Late one night, you dug me out of my grave and
[03:11.28] Saved my heart from the fate of
[03:13.31] Ophelia
[03:17.04] Keep it one hundred
[03:18.39] On the land, the sea, the sky (Land, the sea)
[03:21.15] Pledge allegiance to your hands (Your hands)
[03:23.24] Your team, your vibes
[03:24.91] Don't care where the hell you been (Been)
[03:26.99] 'Cause now, you're mine ('Cause now)
[03:28.71] It's 'bout to be the sleepless night
[03:30.55] You've been dreaming of
[03:33.83] The fate of Ophelia
[03:36.15] 
[03:37.27] You saved my heart from the fate of
[03:40.39] Ophelia
[03:43.39]$lrc$,
        '{}', 5210351, 'afb4f8b26862d11f7fcdcb3960474345fa21ebd8bc2f3ce91e6e45877f63dde9', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('4c4c4c42-addc-576d-ab87-fc766df83e5e', 'Training Season', 'Dua Lipa', 'Training Season', 210,
        'training-season.mp3', 'training-season.low.mp3', 'training-season.jpg',
        $lrc$[00:08.17] Are you someone that I can give my heart to?
[00:14.39] Or just the poison that I'm drawn to?
[00:18.11] It can be hard to tell the difference late at night
[00:23.90] Play fair, is that a compass in your nature?
[00:29.92] Or are you tricky?
[00:31.59] 'Cause I've been there
[00:33.76] And baby, I don't need to learn my lesson twice
[00:38.69] ♪
[00:41.72] But if you really wanna go there
[00:45.13] You should know I
[00:47.15] I need someone to hold me close, deeper than I've ever known
[00:50.80] Whose love feels like a rodeo, knows just how to take control
[00:55.51] When I'm vulnerable, he's straight-talking to my soul
[00:58.64] Conversation overload, got me feeling vertigo
[01:04.50] Are you somebody who can go there?
[01:08.75] 'Cause I don't wanna have to show ya
[01:12.42] If that ain't you, then let me know, yeah
[01:16.57] 'Cause training season's over (training season's over)
[01:26.31] I tried to see my lovers in a good light
[01:32.33] Don't wanna do it just to be nice
[01:36.02] Don't wanna have to teach you how to love me right
[01:41.83] I hope it hits me like an arrow
[01:47.41] Someone with some potential
[01:51.14] Is it too much to ask for, who understands?
[01:57.08] I need someone to hold me close, deeper than I've ever known
[02:01.10] Whose love feels like a rodeo, knows just how to take control
[02:06.88] When I'm vulnerable, he's straight-talking to my soul
[02:08.88] Conversation overload, got me feeling vertigo
[02:15.35] Are you somebody who can go there?
[02:19.14] 'Cause I don't wanna have to show ya
[02:22.99] If that ain't you, then let me know, yeah
[02:26.74] 'Cause training season's over
[02:29.62] Can you compete?
[02:31.69] Now is your time
[02:33.66] Run when you hear that whistle blow
[02:37.22] Are you on my team?
[02:39.52] Or stuck on the sidelines waiting for someone to tell you to go?
[02:46.84] ♪
[02:50.14] For someone to tell you to go
[02:54.08] You should know I
[02:56.14] I need someone to hold me close, deeper than I've ever known
[02:59.68] Whose love feels like a rodeo, knows just how to take control
[03:05.54] When I'm vulnerable, he's straight-talking to my soul (if that ain't you, then let me know, yeah)
[03:07.44] Conversation overload 'cause training season's over
[03:09.19] 'Cause training season's over (training season's over)
[03:17.32] ♪
[03:24.89] Training season's over
[03:27.62]$lrc$,
        '{}', 5039376, 'c014f79d496b5c7c71744ebbff4e1fe52966912840fced200f0dd34afff4312e', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('a8762096-e51a-5dac-a9ef-a0c5faf2b3fa', 'Beauty and a Beat', 'Justin Bieber', 'Believe', 228,
        'beauty-and-a-beat.mp3', 'beauty-and-a-beat.low.mp3', 'beauty-and-a-beat.jpg',
        $lrc$[00:15.43] Show you off, yeah
[00:17.84] Tonight I wanna show you off, oh, oh
[00:21.68] What you got, yeah
[00:25.46] A billion could've never bought, oh, oh, oh
[00:29.96] We gonna party like it's 3012 tonight
[00:34.48] I wanna show you all the finer things in life
[00:37.92] So just forget about the world, we're young tonight
[00:41.71] I'm coming for ya, I'm coming for ya
[00:44.72] 'Cause all I need
[00:51.04] Is a beauty and a beat
[00:53.77] Who can make my life complete, woah-oh
[01:00.82] It's all 'bout you
[01:05.63] When the music makes you move
[01:09.14] Baby, do it like you do, ooh-woah, oh, oh
[01:31.11] Body rock, yeah
[01:33.38] I wanna feel your body rock, oh, oh
[01:37.53] Take a bow, yeah
[01:40.63] Girl on the hottest ticket now, oh, oh
[01:45.04] We gonna party like it's 3012 tonight
[01:49.78] I wanna show you all the finer things in life
[01:53.55] So just forget about the world, we're young tonight
[01:57.40] I'm coming for ya, I'm coming for ya
[02:00.04] 'Cause all I need
[02:06.40] Is a beauty and a beat
[02:09.78] Who can make my life complete, woah-oh
[02:15.08] It's all 'bout you
[02:20.79] When the music makes you move
[02:25.21] Baby, do it like you do, ooh-woah, oh, oh
[02:38.94]$lrc$,
        '{}', 5308462, 'af6c00392528555127bf89f39ec148a6edabe5019adf327497dee3cbb37427dc', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('da047054-258c-50be-9347-ca6acf6c7513', 'Upside Down', 'Diana Ross', 'Diana', 246,
        'upside-down.mp3', 'upside-down.low.mp3', 'upside-down.jpg',
        $lrc$[00:09.96] I said upside down you're turning me
[00:12.21] You're giving love instinctively
[00:14.78] 'Round and 'round you're turning me
[00:19.38] Upside down
[00:21.99] Boy, you turn me inside out
[00:25.61] And, 'round and 'round
[00:28.40] Upside down
[00:30.92] Boy, you turn me inside out
[00:34.59] And, 'round and 'round
[00:37.96] Instinctively you give to me
[00:40.13] The love that I need
[00:42.43] I cherish the moments with you
[00:46.75] Respectfully, I say to thee
[00:48.70] I'm aware that you're cheating
[00:51.21] When no one makes me feel like you do
[00:54.74] Upside down
[00:57.50] Boy, you turn me inside out
[01:01.24] And, 'round and 'round
[01:03.72] Upside down
[01:06.47] Boy, you turn me inside out
[01:10.01] And, 'round and 'round
[01:13.33] I know you got charm and appeal
[01:15.52] You always play the field
[01:17.84] I'm crazy to think you are all mine
[01:22.21] As long as the sun continues to shine
[01:26.34] There's a place in my heart for you
[01:28.08] That's the bottom line
[01:30.10] Upside down
[01:32.88] Boy, you turn me inside out
[01:36.48] And, 'round and 'round
[01:39.05] Upside down
[01:41.74] Boy, you turn me inside out
[01:45.39] And, 'round and 'round
[01:48.74] Instinctively you give to me
[01:50.81] The love that I need
[01:53.29] I cherish the moments with you
[01:57.55] Respectfully, I say to thee
[01:59.42] I'm aware that you're cheating
[02:01.92] But no one makes me feel like you do
[02:05.64] Upside down
[02:08.28] Boy, you turn me inside out
[02:11.84] And, 'round, 'round
[02:14.58] Upside down
[02:17.04] Boy, you turn me inside out
[02:20.65] And, 'round and 'round
[02:23.29] Upside down
[02:25.89] Boy, you turn me inside out
[02:29.46] And, 'round and 'round
[02:32.04] Upside down
[02:34.81] Boy, you turn me inside out
[02:38.34] And, 'round and 'round
[02:41.06] Upside down you're turning me
[02:42.86] You're giving love instinctively
[02:45.45] 'Round and 'round you're turning me
[02:47.30] I say to thee, respectfully
[02:49.86] Upside down you're turning me
[02:51.80] You're giving love instinctively
[02:54.29] Around and 'round you're turning me
[02:56.26] I say to thee, respectfully
[02:58.38] I said upside down you're turning me
[03:00.67] You're giving love instinctively
[03:03.12] Around and 'round you're turning me
[03:05.22] I say to thee, respectfully
[03:07.77] Upside down you're turning me
[03:09.56] You're giving love instinctively
[03:12.04] 'Round and 'round you're turning me
[03:13.96] I say to thee, respectfully
[03:16.51] Upside down you're turning me
[03:17.92]$lrc$,
        '{}', 5940088, '1ce1bb7f297d30a9267fe021b712ad0dca44be72b26689a4d3f3688ae5a42cca', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('0ab67e11-fbb9-599f-b9c1-ae2f25d7cda6', 'Man I Need', 'Olivia Dean', 'Man I Need', 184,
        'man-i-need.mp3', 'man-i-need.low.mp3', 'man-i-need.jpg',
        $lrc$[00:00.50]Talk to me, talk to me
[00:04.50]Talk to me, talk to me
[00:09.45]Looks like we're making up for lost time
[00:13.42]Need you to spell it out for me
[00:17.60]Bossa nova on all night
[00:21.57]It's like a type of alchemy
[00:25.75]Introduce me to your best friend
[00:29.76]I can come and slot right in
[00:33.66]A satellite ain't even that far
[00:37.73]I kinda wonder where you are
[00:40.43]Already know I can't leave it alone
[00:43.75]You're on my mind, mmm
[00:48.41]Already gave you the time and the place
[00:51.75]So don't be shy
[00:54.22]Just come be the man I need
[00:57.04]Tell me you got something to give
[00:58.97]I want it
[01:01.04]I kinda like it when you call me wonderful
[01:04.92]Whatever the type of talk it is
[01:07.05]Come on, then
[01:09.07]I gotta know you're meant to be the man I need
[01:12.92]Talk to me
[01:14.90]Talk to me
[01:16.68]Mmm, talk to me, talk to me
[01:18.68]Be the man that I need, baby
[01:21.11]Talk to me, talk to me
[01:22.66]Be the man that I need, need, need
[01:25.11]Talk to me, talk to me
[01:26.68]Be the man that I need, baby
[01:29.13]Talk to me, talk to me
[01:30.80]Be the man, man, man, man, man
[01:34.06]I'd like to think you feel the same way
[01:38.08]But I can't tell with you sometimes
[01:42.05]So, baby, let's get on the same page
[01:46.15]Stop making me read between the lines
[01:49.02]Already know I can't leave it alone
[01:52.36]You're on my mind, mmm
[01:57.03]Already gave you the time and the place
[02:00.37]So don't be shy
[02:02.83]Just come be the man I need
[02:05.57]Tell me you got something to give
[02:07.56]I want it
[02:09.59]I kinda like it when you call me wonderful
[02:13.44]Whatever the type of talk it is
[02:15.67]Come on, then
[02:17.64]I gotta know you're meant to be the man I need
[02:21.47]Talk to me
[02:23.45]Talk to me
[02:25.45]Talk to me
[02:27.48]Talk to me
[02:29.28]Mmm, talk to me, talk to me
[02:31.30]Be the man that I need, baby
[02:33.70]Talk to me, talk to me
[02:35.28]Be the man that I need, need, need
[02:37.76]Talk to me, talk to me
[02:39.35]Be the man that I need, baby
[02:41.80]Talk to me, talk to me
[02:43.31]Be the man, man, man, man, man
[02:46.88]Mmm
[02:48.93]Mmm-mmm-mmm-mmm-mmm
[02:52.92]Mmm-mmm-mmm
[02:56.98]Mmm, mmm-mmm-mmm-mmm, mmm-mmm, mmm-mmm
[03:02.01]$lrc$,
        '{}', 4353007, '67af682e2729c9584ff7195dd6b5fca01e4d850d3780f0e309ea3960ed96867b', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('0f5b1d47-6eac-56aa-8c45-e56b8ebc41dc', 'So Easy (To Fall in Love)', 'Olivia Dean', 'So Easy', 169,
        'so-easy-to-fall-in-love.mp3', 'so-easy-to-fall-in-love.low.mp3', 'so-easy-to-fall-in-love.jpg',
        $lrc$[00:05.66]I could be the twist, the one to make you stop
[00:08.92]The icing on your cake, the cherry on the top
[00:12.36]It's heaven in my heart, and we could find you some space, mmm
[00:19.40]I could be the world to you, the missing piece
[00:22.60]That extra sentimental kind of chemistry
[00:25.99]Some people make it hard, with me, that isn't the case
[00:30.54]'Cause I make it so easy to fall in love
[00:37.28]So come give me a call, and we'll fall into us
[00:44.07]I'm the perfect mix of Saturday night and the rest of your life
[00:49.52]Anyone with a heart would agree
[00:53.21]It's so easy
[00:56.46]To fall in love with
[00:58.68]The way I do my hair, the way I make you laugh
[01:02.02]The way we like to share a walk in Central Park
[01:05.69]I could be fresh air, might be the girl of your dreams
[01:11.89]There's no need to hide if you're into me
[01:15.33]'Cause I'm into you quite intimately
[01:18.75]And maybe one night could turn into three
[01:21.98]Well, I'm down to see
[01:23.70]'Cause I make it so easy to fall in love
[01:30.46]So come give me a call, and we'll fall into us
[01:37.21]I'm the perfect mix of Saturday night and the rest of your life
[01:42.58]Anyone with a heart would agree
[01:46.39]It's so easy
[01:49.59]To fall in love with me
[01:54.58]Me, yeah
[01:58.00]Me, me
[02:02.68]Me, me
[02:05.26]It's so easy
[02:08.67]It's so easy
[02:12.12]It's so easy
[02:14.88]Hey, yeah, hey
[02:18.20]So easy to fall in love
[02:23.63]So come give me a call, and we'll fall into us
[02:30.34]I'm the perfect mix of Saturday night and the rest of your life
[02:35.78]Anyone with a heart would agree
[02:39.54]It's so easy
[02:42.76]To fall in love with me
[02:46.59]$lrc$,
        '{}', 3769422, '541adedc74894698f557a3c15abcc03497c4a335f1fb8afad41c1e76b14e9b76', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('7323541c-237c-5c32-8ee1-35af36cf2080', 'Nicole Kidman', 'ADELA', 'Nicole Kidman', 180,
        'nicole-kidman.mp3', 'nicole-kidman.low.mp3', 'nicole-kidman.jpg',
        $lrc$[00:00.01]Ooh, ooh, whoa
[00:05.04]Body with me (ooh, hey), yeah, yeah
[00:08.82]Oh, you're so good
[00:11.87]Ooh, ooh
[00:13.71]Every single night
[00:16.05]I pray that my tits are sittin' right
[00:19.39]Moulin Rouge, my corset is so tight
[00:22.53]Babygirl in control, I feel like Nicole
[00:27.09]And every single day (ah)
[00:29.75]I wake up, the world is my buffet (ah-ah, ah-ah)
[00:33.16]I fly out, fuck up another stage (ah-ah)
[00:36.31]Babygirl in control, I feel like Nicole
[00:40.08]I feel like
[00:41.17]Ooh, spend a couple hours in my room
[00:45.89]Should I wear Louboutins or Jimmy Choos?
[00:49.41]Try 'em in the mirror, fully nude
[00:52.40]Like, ooh-ooh, ooh-ooh, ooh (ooh)
[00:56.02]My bra should probably be a bigger size
[00:59.19]Maybe that's why they can't look me in my eyes (they're up here)
[01:02.66]Been a minute since the driver's been outside
[01:05.92]I gotta slide, slide
[01:08.23]I pull up (uh-huh), step out (uh-huh)
[01:11.86]Get your pictures 'cause I'm not gonna stay for long
[01:15.20]I'll say, "Hi" (I'm gone), bye-bye
[01:18.01]Live vicariously through me, write my life like it's a movie, like
[01:21.74]Every single night
[01:24.10]I pray that my tits are sittin' right
[01:27.64]Moulin' Rouge, my corset is so tight
[01:30.72]Babygirl in control, I feel like Nicole (ah)
[01:35.37]And every single day (ah-ah)
[01:37.81]I wake up, the world is my buffet (ah-ah, ah-ah)
[01:41.23]I fly out, fuck up another stage (ah-ah, ah-ah)
[01:44.32]Babygirl in control, I feel like Nicole
[01:48.03]I feel like
[01:49.41]Don't (don't, don't) interrupt me
[01:52.84]When I talk my shit, don't interrupt me
[01:56.08]'Cause everything you say it dictates your destiny (uh-ah)
[01:59.40]That's why I put "Pop Princess" on my license plate (ah)
[02:02.88]I pull up (uh-huh), step out (uh-huh)
[02:06.28]Get your pictures 'cause I'm not gonna stay for long
[02:09.65]I'll say, "Hi" (I'm gone), bye-bye
[02:12.34]Live vicariously through me, write my life like it's a movie, like
[02:16.39]Every single night (ah-ah)
[02:18.64]I pray that my tits are sittin' right (ah-ah, ah-ah)
[02:22.01]Moulin Rouge, my corset is so tight (ah-ah)
[02:25.19]Babygirl in control, I feel like Nicole (I feel like Nicole)
[02:29.65]And every single day (ah-ah)
[02:32.22]I wake up, the world is my buffet (ah-ah, ah-ah)
[02:35.62]I fly out, fuck up another stage (ah-ah)
[02:38.84]Babygirl in control, I feel like Nicole
[02:42.48]I feel like
[02:44.74]Tonight (tonight)
[02:48.28]I'm so in control (I'm so in)
[02:51.64]Tonight (tonight)
[02:55.04]I feel like Nicole$lrc$,
        '{}', 4275184, '7cf960bd3262df3b2cfcc8b531ea38762dd3d695721e635feb5dc66fa1be2751', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('cd2165a3-e25f-575c-ada9-00024b6996cc', 'Babydoll', 'Jamie Miller', 'Babydoll', 179,
        'babydoll.mp3', 'babydoll.low.mp3', 'babydoll.jpg',
        $lrc$[00:08.65] There's something about how you dance
[00:10.74] You got the cool confidence
[00:12.81] I think you're just what I need
[00:16.85] You got that look in your eye
[00:18.70] Like you might ruin my life
[00:20.78] But, baby, sign me up please
[00:23.46] I say, "Bring it on"
[00:26.88] Bring it on over here
[00:28.94] Babydoll, those eyes could bring me to my knees
[00:33.08] Bring it on
[00:34.82] Bring it on over here
[00:36.75] Let me make myself clear
[00:38.96] If someone's gonna hurt me
[00:43.11] If someone's gonna tear my world in two
[00:47.05] If someone's gonna wreck me
[00:49.85] Believe me, baby
[00:52.33] That someone's gotta be you
[00:56.68] If you're gonna leave me broken-hearted
[01:00.54] Then maybe, baby, we should just get started
[01:03.99] 'Cause that someone's gotta be
[01:06.52] That someone's gotta be, gotta be
[01:08.44] That someone's gotta be you
[01:13.38] Now that I spent a little time in your heaven
[01:17.35] It's like I'm staring down a weapon
[01:20.23] It could be good, it could be bad, it could just leave me a mess
[01:24.53] No, it don't make no sense
[01:26.48] But I say, "Bring it on"
[01:30.35] Bring it on over here
[01:32.35] Babydoll, those eyes could bring me to my knees
[01:36.37] Bring it on
[01:38.22] Bring it on over here
[01:40.11] Let me make myself clear
[01:42.41] If someone's gonna hurt me
[01:46.54] If someone's gonna tear my world in two
[01:50.66] If someone's gonna wreck me
[01:53.22] Believe me, baby
[01:55.92] That someone's gotta be you
[02:00.03] If you're gonna leave me broken-hearted
[02:03.91] Then maybe, baby, we should just get started
[02:07.07] 'Cause that someone's gotta be
[02:10.02] That someone's gotta be, gotta be
[02:11.93] That someone's gotta be you
[02:14.37] 
[02:31.83] If you're gonna leave me broken-hearted
[02:35.78] Then maybe, baby, we should just get started
[02:39.05] 'Cause that someone's gotta be
[02:41.69] That someone's gotta be, gotta be
[02:43.54] That someone's gotta be you
[02:47.69] That someone's gotta be
[02:49.57] That someone's gotta be, gotta be
[02:51.28] That someone's gotta be you
[02:54.09]$lrc$,
        '{}', 4431426, '8a311b34ef671223c3d810654da20d7d5ee2db06013200e9054122af6749f4c0', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('7dadd3be-7b0a-5b43-8585-0a5e4656df64', 'Cruel Summer', 'Taylor Swift', 'Lover', 179,
        'cruel-summer.mp3', 'cruel-summer.low.mp3', 'cruel-summer.jpg',
        $lrc$[00:00.83] (Yeah, yeah, yeah, yeah)
[00:05.54] Fever dream high in the quiet of the night
[00:08.60] You know that I caught it
[00:11.58] Bad, bad boy
[00:13.24] Shiny toy with a price
[00:14.79] You know that I bought it
[00:16.83] Killing me slow, out the window
[00:19.78] I'm always waiting for you to be waiting below
[00:22.61] Devils roll the dice, angels roll their eyes
[00:25.46] What doesn't kill me makes me want you more
[00:28.55] And it's new, the shape of your body
[00:31.56] It's blue, the feeling I've got
[00:34.23] And it's ooh, whoa, oh
[00:37.06] It's a cruel summer
[00:39.74] It's cool, that's what I tell 'em
[00:42.72] No rules in breakable heaven
[00:45.64] But ooh, whoa oh
[00:48.00] It's a cruel summer
[00:51.00] With you
[00:53.71] Hang your head low
[00:55.52] In the glow of the vending machine
[00:57.13] I'm not dying
[00:59.49] You say that we'll just screw it up in these trying times
[01:02.48] We're not trying
[01:04.87] So cut the headlights, summer's a knife
[01:07.46] I'm always waiting for you just to cut to the bone
[01:10.40] Devils roll the dice, angels roll their eyes
[01:13.03] And if I bleed, you'll be the last to know
[01:16.14] Oh, it's new, the shape of your body
[01:19.66] It's blue, the feeling I've got
[01:22.29] And it's ooh, whoa, oh
[01:24.98] It's a cruel summer
[01:27.70] It's cool, that's what I tell 'em
[01:30.89] No rules in breakable heaven
[01:33.46] But ooh, whoa, oh
[01:36.44] It's a cruel summer
[01:39.19] With you
[01:39.89] I'm drunk in the back of the car
[01:41.83] And I cried like a baby coming home from the bar (oh)
[01:44.60] Said, "I'm fine," but it wasn't true
[01:47.66] I don't wanna keep secrets just to keep you
[01:50.69] And I snuck in through the garden gate
[01:52.97] Every night that summer just to seal my fate (oh)
[01:56.19] And I screamed for whatever it's worth
[01:58.94] "I love you," ain't that the worst thing you ever heard?
[02:02.30] He looks up grinning like a devil
[02:04.81] It's new, the shape of your body
[02:07.59] It's blue, the feeling I've got
[02:10.41] And it's ooh, whoa, oh
[02:13.02] It's a cruel summer
[02:15.70] It's cool, that's what I tell 'em
[02:18.64] No rules, in breakable heaven
[02:21.55] But ooh, whoa, oh
[02:24.30] It's a cruel summer
[02:27.02] With you
[02:27.93] I'm drunk in the back of the car
[02:29.96] And I cried like a baby coming home from the bar (oh)
[02:32.93] Said, "I'm fine," but it wasn't true
[02:35.26] I don't wanna keep secrets just to keep you
[02:38.50] And I snuck in through the garden gate
[02:41.39] Every night that summer just to seal my fate (oh)
[02:44.35] And I screamed for whatever it's worth
[02:46.98] "I love you," ain't that the worst thing you ever heard?
[02:51.09] (Yeah, yeah, yeah, yeah)
[02:54.96]$lrc$,
        '{}', 4308675, '51ddd8abb55a997c70e3438ecd14b11dc6e6b28e46c427c27cc6383dcbbbf450', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('ffdfcd3c-a6e8-5836-8f71-48e6a3939fe8', 'Flowers', 'Miley Cyrus', 'Endless Summer Vacation', 200,
        'flowers.mp3', 'flowers.low.mp3', 'flowers.jpg',
        $lrc$[00:07.63] We were good, we were gold
[00:11.83] Kinda dream that can't be sold
[00:15.88] We were right 'til we weren't
[00:19.86] Built a home and watched it burn
[00:24.05] Mmm, I didn't wanna leave you, I didn't wanna lie
[00:28.47] Started to cry, but then remembered I
[00:33.22] I can buy myself flowers
[00:37.31] Write my name in the sand
[00:41.11] Talk to myself for hours
[00:45.24] Say things you don't understand
[00:49.56] I can take myself dancing
[00:53.32] And I can hold my own hand
[00:56.42] Yeah, I can love me better than you can
[01:01.43] Can love me better, I can love me better, baby
[01:05.61] Can love me better, I can love me better, baby
[01:08.77] Paint my nails cherry red
[01:12.72] Match the roses that you left
[01:16.83] No remorse, no regret
[01:21.03] I forgive every word you said
[01:24.98] Ooh, I didn't wanna leave you, baby, I didn't wanna fight
[01:29.45] Started to cry, but then remembered I
[01:34.39] I can buy myself flowers
[01:38.44] Write my name in the sand
[01:42.19] Talk to myself for hours, yeah
[01:46.27] Say things you don't understand
[01:50.48] I can take myself dancing, yeah
[01:54.68] I can hold my own hand
[01:57.50] Yeah, I can love me better than you can
[02:02.53] Can love me better, I can love me better, baby
[02:06.77] Can love me better, I can love me better, baby
[02:10.67] Can love me better, I can love me better, baby
[02:14.67] Can love me better, I (ooh, I)
[02:18.31] I didn't wanna leave you, I didn't wanna fight
[02:22.24] Started to cry, but then remembered I
[02:27.22] I can buy myself flowers (uh-huh)
[02:31.27] Write my name in the sand
[02:35.01] Talk to myself for hours (yeah)
[02:39.15] Say things you don't understand (you never will)
[02:43.38] I can take myself dancing, yeah
[02:47.43] I can hold my own hand
[02:50.49] Yeah, I can love me better than
[02:54.55] Yeah, I can love me better than you can
[02:59.56] Can love me better, I can love me better, baby (oh, oh)
[03:03.51] Can love me better, I can love me better, baby (than you can)
[03:07.68] Can love me better, I can love me better, baby
[03:11.77] Can love me better, I
[03:14.19]$lrc$,
        '{}', 4299737, '4b4c13223d5f1ecbd7001ef827d57e724fdc099d4fd3fc7a3740edd10b2787eb', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('1f83b774-799c-5f9e-849e-e031c72d6d5b', 'As It Was', 'Harry Styles', 'Harry''s House', 166,
        'as-it-was.mp3', 'as-it-was.low.mp3', 'as-it-was.jpg',
        $lrc$[00:00.29] Come on, Harry, we wanna say "good night" to you!
[00:05.02] 
[00:14.21] Holding me back
[00:16.23] Gravity's holding me back
[00:18.77] I want you to hold out the palm of your hand
[00:21.85] Why don't we leave it at that?
[00:25.12] Nothing to say
[00:27.12] When everything gets in the way
[00:29.88] Seems you cannot be replaced
[00:32.89] And I'm the one who will stay
[00:34.80] Oh-oh-oh
[00:37.63] In this world
[00:40.46] It's just us
[00:44.26] You know it's not the same as it was
[00:48.89] In this world
[00:51.62] It's just us
[00:55.28] You know it's not the same as it was
[01:00.28] As it was
[01:03.06] As it was
[01:06.33] You know it's not the same
[01:09.33] Answer the phone
[01:11.54] Harry, you're no good alone
[01:14.17] Why are you sitting at home on the floor?
[01:16.96] What kind of pills are you on?
[01:20.29] Ringing the bell
[01:22.38] And nobody's coming to help
[01:25.23] Your daddy lives by himself
[01:27.76] He just wants to know that you're well
[01:30.20] Oh-oh-oh
[01:33.07] In this world
[01:35.78] It's just us
[01:39.21] You know it's not the same as it was
[01:44.07] In this world
[01:46.70] It's just us
[01:50.35] You know it's not the same as it was
[01:55.44] As it was
[01:58.25] As it was
[02:01.37] You know it's not the same
[02:04.57] Go home, get ahead, light-speed internet
[02:07.24] I don't wanna talk about the way that it was
[02:10.17] Leave America, two kids follow her
[02:12.97] I don't wanna talk about who's doing it first
[02:18.08] Hey!
[02:21.01] 
[02:23.03] As it was
[02:26.23] You know it's not the same as it was
[02:31.38] As it was
[02:34.06] As it was
[02:35.39]$lrc$,
        '{}', 3672987, '369a64575cc31081c0ba69333be7ac8c56fe6f5e906555afa7a254726d7d1381', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('66adbfdc-c877-5f86-891f-d335df3f8c14', 'Die With A Smile', 'Lady Gaga', 'Die With A Smile', 252,
        'die-with-a-smile.mp3', 'die-with-a-smile.low.mp3', 'die-with-a-smile.jpg',
        $lrc$[00:03.34] Ooh, ooh
[00:06.79] 
[00:09.16] I, I just woke up from a dream
[00:15.91] But you and I had to say goodbye
[00:20.46] And I don't know what it all means
[00:24.78] But since I survived, I realized
[00:29.36] Wherever you go, that's where I'll follow
[00:34.15] Nobody's promised tomorrow
[00:38.63] So I'ma love you every night like it's the last night
[00:42.64] Like it's the last night
[00:44.80] If the world was ending, I'd wanna be next to you
[00:53.98] If the party was over and our time on Earth was through
[01:03.04] I'd wanna hold you just for a while
[01:07.69] And die with a smile
[01:12.33] If the world was ending, I'd wanna be next to you
[01:20.88] (Ooh, ooh)
[01:25.01] Oh-ooh, lost, lost in the words that we scream
[01:33.16] I don't even wanna do this anymore
[01:37.85] 'Cause you already know what you mean to me
[01:41.36] And our love's the only one worth fighting for
[01:46.92] Wherever you go, that's where I'll follow
[01:51.55] Nobody's promised tomorrow
[01:56.13] So I'ma love you every night like it's the last night
[02:00.02] Like it's the last night
[02:02.34] If the world was ending, I'd wanna be next to you
[02:11.41] If the party was over and our time on Earth was through
[02:20.30] I'd wanna hold you just for a while
[02:25.11] And die with a smile
[02:29.63] If the world was ending, I'd wanna be next to you
[02:38.33] Right next to you
[02:43.20] Next to you
[02:47.68] Right next to you
[02:51.37] Oh-oh, oh
[02:54.94] 
[03:10.95] If the world was ending, I'd wanna be next to you
[03:19.70] If the party was over and our time on Earth was through
[03:29.23] I'd wanna hold you just for a while
[03:33.64] And die with a smile
[03:38.26] If the world was ending, I'd wanna be next to you
[03:47.29] If the world was ending, I'd wanna be next to you
[03:55.88] Ooh, ooh
[03:58.90] I'd wanna be next to you
[04:02.58]$lrc$,
        '{}', 5569800, 'd1adad31dba1dba67106a65db0d4ecc38555034f4445e49561057c2d54dd1d63', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('3e7775a0-bc60-5892-8a39-00d4da3110bf', 'Komang', 'Raim Laode', 'Komang', 222,
        'komang.mp3', 'komang.low.mp3', 'komang.jpg',
        $lrc$[00:16.47] Dari kejauhan, tergambar cerita tentang kita
[00:25.67] Terpisah jarak dan waktu
[00:30.69] Ingin kuungkapkan rindu lewat kata indah
[00:40.02] Tak cukup untuk dirimu
[00:43.78] Sebab kau terlalu indah dari sekedar kata
[00:50.29] Dunia berhenti sejenak menikmati indahmu
[00:59.04] 
[01:02.16] Dan apabila tak bersamamu
[01:05.73] Kupastikan kujalani dunia tak seindah kemarin
[01:16.33] Sederhana, tertawamu sudah cukup
[01:22.05] Lengkapi sempurnanya hidup bersamamu
[01:31.04] 
[01:38.77] Jika hari kulalui tanpa hawamu
[01:45.95] Percuma senyumku dengan dia, oh
[01:55.22] 
[02:09.69] Dan apabila tak bersamamu
[02:13.69] Kupastikan kujalani dunia tak seindah kemarin
[02:24.84] Sederhana, tertawamu sudah cukup
[02:30.26] Lengkapi sempurnanya hidup bersamamu
[02:39.00] Apabila tak bersamamu
[02:42.67] Kupastikan kujalani dunia tak seindah kemarin
[02:52.48] Sederhana, tertawamu sudah cukup
[02:58.82] Lengkapi sempurnanya hidup bersamamu
[03:09.27] Hu-uh-uh
[03:13.50] Hu, hu-uh-uh
[03:19.33] 
[03:21.56] Sebab kau terlalu indah dari sekedar kata
[03:28.55] Dunia berhenti sejenak menikmati indahmu
[03:34.66]$lrc$,
        '{}', 5129076, 'e97d9be0154710e30a095db5e50931c39f5e74ffa831416f40d3fa0a3141db87', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('5f94d6c8-8c57-5685-bc02-99fc12bf33ae', 'Masa Sepi', 'Bernadya', 'Masa Sepi', 214,
        'masa-sepi.mp3', 'masa-sepi.low.mp3', 'masa-sepi.jpg',
        $lrc$[00:12.99] Masa ini datang lagi
[00:18.48] Namamu belum juga pergi dari hati
[00:24.30] Rintik kembali membasahi pipi
[00:29.75] Sebab bayangmu masih di sini
[00:35.51] Kukira hanya sekali
[00:40.72] Ku dihantui kenangan indah memori
[00:46.60] Luka yang kau gores membekas abadi
[00:52.31] Namun ku masih ingin kau kembali
[00:58.13] Dulu kukira ku akan kuat
[01:03.61] Kini aku hilang akal sehat
[01:09.43] Kau 'kan s'lalu jadi yang kutunggu sampai nanti
[01:15.76] Saat masa sepi tak lagi mau menghampiri
[01:32.10] Kukira hanya sekali
[01:37.42] Ku dihantui kenangan indah memori
[01:42.92] Luka yang kau gores membekas abadi
[01:48.96] Namun ku masih ingin kau kembali
[01:54.42] Dulu kukira ku akan kuat
[02:00.26] Kini aku hilang akal sehat
[02:05.70] Kau 'kan s'lalu jadi yang kutunggu sampai nanti
[02:12.10] Saat masa sepi tak lagi mau menghampiri
[02:17.36] Sejenak kukira sudah
[02:22.89] Tak mungkin lagi kau terlintas
[02:28.39] Hariku yang tak ada jeda
[02:33.85] Namun saat semua reda
[02:36.85] Yang datang di kepala
[02:39.65] Tetap kamu juga
[02:44.85] Dulu kukira ku akan kuat
[02:50.84] Kini aku hilang akal sehat
[02:56.69] Kau 'kan s'lalu jadi yang kutunggu sampai nanti
[03:03.05] Saat masa sepi tak lagi mau menghampiri
[03:09.81] Huuu
[03:13.27] Saat masa sepi tak lagi mau menghampiri
[03:32.92]$lrc$,
        '{}', 4591430, 'b37c05851148addaefc86010915922523adffcb53c09b4945f55a632200b8b06', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('40721bcd-ac22-55c8-ad76-bcd5df21ee08', 'Sorai', 'Nadin Amizah', 'Sorai', 278,
        'sorai.mp3', 'sorai.low.mp3', 'sorai.jpg',
        $lrc$[00:41.22] Langit dan laut saling membantu
[00:47.83] Mencipta awan hujan pun turun
[00:54.42] Ketika dunia saling membantu
[01:00.91] Lihat, cinta mana yang tak jadi satu?
[01:08.09] Kau memang manusia sedikit kata
[01:14.61] Bolehkah aku yang berbicara?
[01:21.43] Kau memang manusia tak kasat rasa
[01:28.07] Biar aku yang mengemban cinta
[01:36.08] 
[01:54.55] Awan dan alam saling bersentuh
[02:01.02] Mencipta hangat, Kau pun tersenyum
[02:07.82] Ketika itu kulihat syahdu
[02:14.38] Lihat, hati mana yang tak akan jatuh
[02:21.50] Kau memang manusia sedikit kata
[02:28.20] Bolehkah aku yang berbicara?
[02:34.73] Kau memang manusia tak kasat rasa
[02:41.47] Biar aku yang mengemban cinta
[02:49.15] 
[03:15.06] Kau dan aku saling membantu
[03:21.29] Membasuh hati yang pernah pilu
[03:27.62] Mungkin akhirnya tak jadi satu
[03:34.48] Namun bersorai pernah bertemu
[03:40.23]$lrc$,
        '{}', 5743678, '56dbc6d732aae15bacb1bd125306adf7a4dc981760257dcbb0abf6988951f0a3', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('1160b33b-80e9-5a91-8cdd-9d2f5a601132', 'Semua Aku Dirayakan', 'Nadin Amizah', 'Semua Aku Dirayakan', 311,
        'semua-aku-dirayakan.mp3', 'semua-aku-dirayakan.low.mp3', 'semua-aku-dirayakan.jpg',
        $lrc$[00:22.35] "Terima kasih," katanya
[00:28.13] Semua aku dirayakan
[00:34.03] "Jangan menangis," ku dibuai
[00:39.68] Sampai tenang
[00:43.88] 
[00:45.95] Diciumnya api marahku
[00:52.05] Ternyata kacau bisa luluh
[00:57.87] "Jangan menangis," biar tenang
[01:03.42] Ku dibuai
[01:07.86] 
[01:10.81] Jika malam datang
[01:16.71] Dan takut menyerang
[01:22.64] Kaugenggam apa yang kuragukan
[01:31.70] 
[01:34.66] Tiada yang bilang
[01:40.42] Badainya 'kan reda
[01:45.82] Berhadapan dengan
[01:48.93] Cahaya yang kerap membutakan, hu-uh-uh
[01:57.81] Tiada yang bilang
[02:04.17] Jawaban 'kan datang
[02:09.72] Jauh dari seram
[02:12.54] Yang s'lama ini telah kubayangkan
[02:19.33] Semua aku dirayakan, hm-mm
[02:27.47] 
[02:59.38] Hatiku seberat dunia
[03:05.05] Semua bentuknya kaurayakan
[03:11.29] Menangis pun kau penuh tenang
[03:16.34] Ku dibuai
[03:20.72] 
[03:23.69] Jika malam datang
[03:29.67] Dan takut menyerang
[03:35.48] Kaugenggam apa yang kuragukan
[03:43.49] Hu-wo-hu-uh-uh-uh, hu-uh-uh-uh
[03:49.70] Hu-uh-uh
[03:54.38] 
[03:59.63] Tiada yang bilang
[04:05.57] Badainya 'kan reda
[04:11.16] Berhadapan dengan
[04:14.07] Cahaya yang kerap membutakan, hu-uh-oh
[04:23.01] Tiada yang bilang
[04:29.24] Jawaban 'kan datang
[04:34.72] Jauh dari seram
[04:37.87] Yang s'lama ini telah kubayangkan
[04:44.31] Semua aku dirayakan, hu-oh
[04:50.79]$lrc$,
        '{}', 6618000, '56d3e1c406fa044f7177d9cc8418f2606999582014ac6fd43acadf7ad5ccc63a', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('d27f8c2a-0827-5153-8660-4ddfc8e74caf', 'Tanpa Tergesa', 'Juicy Luicy', 'Sentimental', 219,
        'tanpa-tergesa.mp3', 'tanpa-tergesa.low.mp3', 'tanpa-tergesa.jpg',
        $lrc$[00:08.66] Jaga dulu jarak kita
[00:12.11] Jika tak ingin akhirnya
[00:14.97] Kau menangis lagi
[00:18.83] Jangan terlalu kau dekat
[00:22.08] Jangan buat terikat
[00:24.81] Coba kau rasakan lagi
[00:29.34] Mungkin kau dapat perannya
[00:34.22] Tapi hanya sebagai
[00:37.11] Bayang-bayangnya saja
[00:40.06] Jangan minta jatuh cinta
[00:44.16] Luka lamaku juga belum reda
[00:49.25] Beri dulu aku waktu untuk
[00:53.91] Sembuh sendirinya
[00:59.37] Jangan minta jatuh cinta
[01:04.22] Sakit sebelumnya masih kurasa
[01:09.19] Beri waktu hingga aku mampu
[01:13.83] Lupakan semua
[01:18.92] Jangan terlalu kau dekat
[01:22.07] Jangan buat terikat
[01:24.79] Coba kau rasakan lagi
[01:29.30] Mungkin kau dapat perannya
[01:34.31] Tapi hanya sebagai
[01:37.22] Bayang-bayangnya saja
[01:39.92] Jangan minta jatuh cinta
[01:44.20] Luka lamaku juga belum reda
[01:49.29] Beri dulu aku waktu untuk
[01:53.76] Sembuh sendirinya (sembuh sendirinya)
[01:59.86] Jangan minta jatuh cinta
[02:04.14] Sakit sebelumnya masih kurasa
[02:09.21] Beri waktu hingga aku mampu
[02:13.87] Lupakan semua
[02:15.81] Ha aa aa aaa
[02:18.85] 
[02:37.02] Jangan minta jatuh cinta
[02:42.04] Luka lamaku juga belum reda
[02:47.04] Beri dulu aku waktu untuk
[02:51.11] Sembuh sendirinya
[02:55.11] 
[02:57.25] Bukan 'ku tak jatuh cinta
[03:01.48] Lelah ulang kesalahan yang sama
[03:06.93] Kuingin kita jalani cinta (kuingin kita)
[03:11.96] Kuingin kita jalani cinta
[03:18.15] Tanpa tergesa aa
[03:23.39] Tanpa tergesa ha aa
[03:27.25]$lrc$,
        '{}', 5077406, 'ef7cb9a678868be45021cbc4d6b0798d3dd503b5cf1d627b69baeaa8577c4e01', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('b33ee90f-6cda-5bad-b8da-9a48e2786251', 'Sisa Rasa', 'Mahalini', 'Sisa Rasa', 255,
        'sisa-rasa.mp3', 'sisa-rasa.low.mp3', 'sisa-rasa.jpg',
        $lrc$[00:08.79] Ha-ah-ah-ah
[00:16.77] Melihatmu bahagia, satu hal yang terindah
[00:24.68] Anug'rah cinta yang pernah kupunya
[00:32.28] Kau buatku percaya ketulusan cinta
[00:40.20] Seakan kisah sempurna 'kan tiba
[00:48.13] Masih jelas teringat pelukanmu yang hangat
[00:56.07] Seakan semua tak mungkin menghilang
[01:03.96] Kini hanya kenangan yang telah kau tinggalkan
[01:11.56] Tak tersisa lagi waktu bersama
[01:19.51] Mengapa masih ada
[01:23.44] Sisa rasa di dada
[01:27.52] Di saat kau pergi begitu saja?
[01:35.27] Mampukah ku bertahan
[01:39.21] Tanpa hadirmu, sayang?
[01:43.05] Tuhan, sampaikan rindu untuknya (rindu untuknya)
[01:51.28] Masih jelas teringat (jelas teringat) pelukanmu yang hangat
[01:59.33] Seakan semua tak mungkin menghilang (menghilang)
[02:06.89] Kini hanya kenangan yang t'lah kau tinggalkan
[02:15.05] Tak tersisa lagi waktu bersama (waktu bersama)
[02:22.56] Mengapa masih ada
[02:26.31] Sisa rasa di dada
[02:30.38] Di saat kau pergi begitu saja? (Begitu saja)
[02:38.17] Mampukah ku bertahan
[02:42.29] Tanpa hadirmu, sayang?
[02:45.81] Tuhan, sampaikan rindu untuknya
[02:53.00] (Masih tersimpan) Oh, masih tersimpan
[03:00.82] Setiap kеnangan, ho-wo-wo-oh
[03:08.89] Semua cinta yang kau beri
[03:14.76] Kau takkan terganti
[03:20.52] Mеngapa masih ada (masih ada)
[03:25.83] Sisa rasa di dada (rasa di dada)
[03:29.85] Di saat kau pergi begitu saja?
[03:37.30] Mampukah ku bertahan
[03:41.91] (Tanpa hadirmu, sayang?)
[03:45.64] Tuhan, sampaikan rindu untuknya
[03:53.93] 
[03:57.00] Sampaikan rinduku untuknya
[04:04.34]$lrc$,
        '{}', 5716159, '957fb20146beecf45396d399f61333c6e94eea1aecb53b263bba0fe4425ec8b3', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('cea77c06-e8b4-56b8-9267-81c377926b1b', 'Melawan Restu', 'Mahalini', 'Melawan Restu', 220,
        'melawan-restu.mp3', 'melawan-restu.low.mp3', 'melawan-restu.jpg',
        $lrc$[00:11.96] Hm-mm
[00:16.63] Indah semua cerita
[00:21.76] Yang t'lah terlewati dalam satu cinta
[00:32.52] Kita yang pernah bermimpi
[00:37.85] Jalani semua, hanya ada kita
[00:47.05] Namun ternyata, pada akhirnya
[00:51.68] Tak mungkin bisa kupaksa
[00:55.57] Restunya tak berpihak
[00:58.36] Pada kita
[01:02.57] Mungkinkah aku meminta
[01:06.66] Kisah kita selamanya?
[01:10.82] Tak terlintas dalam benakku
[01:14.91] Bila hariku tanpamu
[01:18.35] S'gala cara t'lah kucoba
[01:22.54] Pertahankan cinta kita
[01:26.88] S'lalu kutitipkan dalam doaku
[01:31.05] Tapi ku tak mampu melawan restu
[01:43.09] Namun ternyata, pada akhirnya
[01:47.52] Tak mungkin bisa kupaksa
[01:51.48] Restunya tak berpihak
[01:54.13] Pada kita
[01:58.58] Mungkinkah aku meminta
[02:02.55] Kisah kita selamanya?
[02:07.13] Tak terlintas dalam benakku
[02:11.07] Bila hariku tanpamu
[02:14.37] S'gala cara t'lah kucoba
[02:18.46] Pertahankan cinta kita (cinta kita)
[02:23.06] S'lalu kutitipkan dalam doaku
[02:26.86] Tapi ku tak mampu melawan restu, ho-oh
[02:38.05] (Mengapa kita terlanjur mencinta?) Ho-ho-wo-oh
[02:44.06] Ho-oh-oh
[02:49.02] Mungkinkah aku meminta
[02:54.59] Kisah kita selamanya?
[02:59.13] Tak terlintas dalam benakku
[03:02.95] Bila hariku tanpamu
[03:06.34] S'gala cara t'lah kucoba
[03:10.88] Pertahankan cinta kita
[03:15.03] S'lalu kutitipkan dalam doaku
[03:18.82] Tapi ku tak mampu melawan restu
[03:31.34]$lrc$,
        '{}', 5164348, '69987090f594e7d5c22c8c04bb9ce8b24882be79929dbcab3a337d3389173b08', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('7dbaa583-5528-5c29-9ba8-13cb9a76db2d', 'Kisah Sempurna', 'Mahalini', 'Mahalini', 273,
        'kisah-sempurna.mp3', 'kisah-sempurna.low.mp3', 'kisah-sempurna.jpg',
        $lrc$[00:08.66] Ha-ah, ha-ah-ah
[00:19.54] Tenggelam, jiwaku dalam angan
[00:26.91] Tersesat, hilang, dan tak tahu arah
[00:35.07] Ku terjebak masa lalu yang kelam
[00:42.51] Tak kulihat lagi cahaya cinta
[00:49.82] Dan kamu hadir coba bawa bahagia
[00:58.34] Ketika ku masih mati rasa
[01:05.54] Kar'na
[01:09.61] Dia yang pertama membuatku cinta
[01:17.55] Dia juga yang pertama membuatku kecewa
[01:25.58] Kamu yang pertama menyembuhkan luka
[01:33.03] Tak ingin lagi ku mengulang keliru akan cinta
[01:41.86] Jadi kisah yang sempurna
[01:50.05] Tenggelam, jiwaku dalam angan
[01:57.49] Tak kulihat lagi cahaya cinta
[02:04.42] Dan kamu hadir coba bawa bahagia
[02:12.06] Ketika ku masih mati rasa
[02:20.37] Kar'na
[02:24.35] Dia yang pertama membuatku cinta
[02:32.46] Dia juga yang pertama membuatku kecewa
[02:40.10] Kamu yang pertama menyembuhkan luka
[02:47.77] Tak ingin lagi ku mengulang keliru akan cinta
[02:56.73] Jadi kisah yang sempurna, wo-oh
[03:03.70] Tuhan, yakinkan cinta ini, wo-oh-oh
[03:12.37] Hati yang terkunci, terbuka kembali
[03:18.85] Dia yang pertama membuatku cinta
[03:27.42] Dia juga yang pertama membuatku kecewa
[03:35.20] Kamu yang pertama menyembuhkan luka
[03:42.85] Tak ingin lagi ku mengulang keliru akan cinta
[03:51.01] (Dia yang pertama membuatku cinta) ho-oh-oh
[03:59.77] Dia juga pertama membuatku kecewa
[04:06.71] (Dia yang pertama)
[04:11.46] Kamu yang sembuhkan luka
[04:14.48] (Tak ingin lagi ku mengulang) ho-oh-oh
[04:19.40] Ho-oh-oh
[04:23.18] Kamu untuk selamanya
[04:27.70]$lrc$,
        '{}', 6307745, 'cdc83c9153b0b2bd448586a9f516ac01f5750c479106eac808669b5933f197ae', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('75e38adc-1d6f-5215-9eec-38d54bb7c04b', 'Bintang di Surga', 'Peterpan', 'Bintang di Surga', 300,
        'bintang-di-surga.mp3', 'bintang-di-surga.low.mp3', 'bintang-di-surga.jpg',
        $lrc$[00:43.00] Masih ku merasa angkuh
[00:46.23] Terbangkan anganku jauh
[00:49.47] Langit 'kan menangkapku
[00:52.56] Walau 'kan terjatuh
[00:55.96] Dan bila semua tercipta
[00:58.91] Hanya untuk ku merasakan
[01:02.64] Semua yang tercipta
[01:05.53] Hampa hidup terasa
[01:10.18] 
[01:14.43] 
[01:21.47] Lelah, tetap ku mencari
[01:24.61] Arti untuk ku membagi
[01:27.85] Menemani langkahku
[01:30.98] Namun tak berarti
[01:34.23] Dan bila semua tercipta
[01:37.49] Tanpa harus ku merasakan
[01:40.95] Cinta yang tersisa
[01:43.96] Hampa hidup terasa
[01:51.01] Bagai bintang di surga
[01:54.58] Dan seluruh warna
[01:57.97] Dan kasih yang setia
[02:00.99] Dan cahaya nyata
[02:04.31] Oh, bintang di surga
[02:07.60] Berikan cerita
[02:10.42] Dan kasih yang setia
[02:13.79] Dan cahaya nyata
[02:25.89] 
[02:35.17] Lelah, tetap ku mencari
[02:38.22] Arti untuk ku membagi
[02:41.53] Menemani langkahku
[02:44.45] Namun tak berarti
[02:47.80] Dan bila semua tercipta
[02:51.11] Tanpa harus ku merasakan
[02:54.84] Cinta yang tersisa
[02:57.40] Hampa hidup terasa
[03:01.44] Bagai bintang di surga
[03:05.12] Dan seluruh warna
[03:08.27] Dan kasih yang setia
[03:11.41] Dan cahaya nyata
[03:14.73] Oh, bintang di surga
[03:17.82] Berikan cerita
[03:21.03] Dan kasih yang setia
[03:24.11] Dan cahaya nyata
[03:34.26] 
[03:53.44] Bintang di surga
[03:59.71]$lrc$,
        '{}', 7231930, '9a641a8d3dcf1c5d57c1b6e8f35f854fbf473b47ab9c72c93c67644e8e90e5fc', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('03b0c175-4da3-5c67-8b46-942d89f496de', 'Ku Katakan Dengan Indah', 'Peterpan', 'Bintang di Surga', 334,
        'ku-katakan-dengan-indah.mp3', 'ku-katakan-dengan-indah.low.mp3', 'ku-katakan-dengan-indah.jpg',
        $lrc$[00:40.86] Kukatakan dengan indah, dengan terluka
[00:46.19] Hatiku hampa
[00:51.22] Sepertinya luka
[00:56.38] Menghampirinya
[01:01.28] Kau beri rasa yang berbeda
[01:05.66] Mungkin ku salah
[01:11.03] Mengartikannya
[01:15.73] Yang kurasa cinta
[01:20.24] Tetapi hatiku
[01:24.47] Selalu meninggikanmu
[01:29.55] Terlalu meninggikanmu
[01:34.49] Selalu meninggikanmu
[01:40.58] Kau hancurkan hatiku, hancurkan lagi
[01:45.43] Kau hancurkan hatiku 'tuk melihatmu
[01:49.96] Kau terangi jiwaku, kau redupkan lagi
[01:55.20] Kau hancurkan hatiku 'tuk melihatmu
[02:00.90] 
[02:21.48] Tetapi hatiku
[02:25.68] Selalu meninggikanmu
[02:30.71] Terlalu meninggikanmu
[02:35.47] Selalu meninggikanmu
[02:40.30] Membuatku terjatuh dan terjatuh lagi
[02:45.35] Membuatku merasakan yang tak terjadi
[02:50.24] Semua yang terbaik dan yang terlewati
[02:55.25] Semua yang terhenti tanpa kuakhiri
[02:59.87] Kau buatku terjatuh dan terjatuh lagi
[03:05.07] Kau buatku merasakan yang tak terjadi
[03:09.94] Semua yang terbaik dan yang terlewati
[03:14.87] Semua yang terhenti tanpa kuakhiri
[03:20.63] 
[03:40.07] Tetapi hatiku
[03:44.28] Selalu meninggikanmu
[03:49.03] Terlalu meninggikanmu
[03:53.73] Selalu meninggikanmu
[04:00.08] Kau hancurkan hatiku, tak tertahan lagi
[04:05.06] Kau hancurkan hatiku 'tuk melihatmu
[04:09.62] Kau terangi jiwaku, kau redupkan lagi
[04:14.67] Kau hancurkan hatiku 'tuk melihatmu
[04:22.92] Kau hancurkan hatiku, hancurkan lagi
[04:28.36] Kau hancurkan hatiku 'tuk melihatmu
[04:32.80] Kau terangi jiwaku, redupkan lagi
[04:37.97] Kau hancurkan hatiku 'tuk melihatmu
[04:42.54] (Kau hancurkan hatiku, hancurkan lagi)
[04:47.96] (Kau hancurkan hatiku 'tuk melihatmu)
[04:52.36] Kau hancurkan hatiku, hancurkan lagi
[04:57.61] Kau hancurkan hatiku, hancurkan lagi
[05:02.40] Kau hancurkan hatiku, hancurkan lagi
[05:07.43] Kau hancurkan hatiku 'tuk melihatmu
[05:12.12] Ho-ho-oh, oh-oh
[05:17.57] Ah-oh-ah, melihatmu
[05:21.10]$lrc$,
        '{}', 8175775, '83aa458db3e15ba6e249a901af4d35b8c9521478b4c372a8a5937a35c068f521', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('fb8f62af-05ba-5c98-8755-3e33eb77e561', 'Ada Apa Denganmu', 'Peterpan', 'Bintang di Surga', 281,
        'ada-apa-denganmu.mp3', 'ada-apa-denganmu.low.mp3', 'ada-apa-denganmu.jpg',
        $lrc$[00:17.48] Sudah, maafkan aku
[00:21.42] Segala salahku
[00:25.76] Dan bila kau tetap bisu
[00:30.00] Ungkapkan salahmu
[00:34.57] Dan aku, sifatku
[00:38.93] Dan aku, khilafku
[00:43.36] Dan aku, cintaku
[00:47.56] Dan aku, rinduku
[00:55.28] 
[01:12.01] Sudah, lupakan semua
[01:16.09] Segala berubah
[01:20.43] Dan kita terlupa
[01:24.72] Dan kita terluka
[01:28.97] Dan aku, sifatku
[01:33.42] Dan aku, khilafku
[01:37.83] Dan aku, cintaku
[01:42.14] Dan aku, rinduku
[01:48.93] Kutanya malam
[01:51.29] Dapatkah kau lihatnya perbedaan
[01:55.59] Yang tak terungkapkan?
[01:57.79] Tapi mengapa kau tak berubah?
[02:01.56] Ada apa denganmu? Ho-ho
[02:06.76] Hanya malam
[02:08.53] Dapat meleburkan segala rasa
[02:13.04] Yang tak terungkapkan?
[02:15.25] Tapi mengapa kau tak berubah?
[02:19.02] Ada apa denganmu?
[02:25.19] 
[02:43.17] Dan aku, sifatku
[02:47.58] Dan aku, khilafku
[02:51.80] Dan aku, cintaku
[02:56.44] Dan aku, rinduku
[03:03.20] Kutanya malam
[03:05.37] Dapatkah kau lihatnya perbedaan
[03:09.76] Yang tak terungkapkan?
[03:11.97] Tapi mengapa kau tak berubah?
[03:15.67] Ada apa denganmu? Wo-ho
[03:21.03] Hanya malam
[03:22.80] Dapat meleburkan segala rasa
[03:27.33] Yang tak terungkapkan?
[03:29.30] Tapi mengapa kau tak berubah?
[03:33.22] Ada apa denganmu? Wo-ho-oh
[03:43.64] Wo-ho-oh-ah
[03:49.04] Ya-ha-ah
[03:53.94] Mm-mm, oh-oh
[03:59.81] Kutanya malam
[04:02.26] Dapatkah kau lihatnya perbedaan
[04:06.48] Yang tak terungkapkan?
[04:08.76] Tapi mengapa kau tak berubah?
[04:12.39] Ada apa denganmu? Wo-ho
[04:18.09]$lrc$,
        '{}', 6887506, 'ed3f33c68e27ace5566617532c4f6f46bdd15105fd676961b5762e3964e1ba87', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('2471c2ac-8d9f-5128-8692-5cfc4446e0ed', 'Mungkin Nanti', 'Peterpan', 'Bintang di Surga', 268,
        'mungkin-nanti.mp3', 'mungkin-nanti.low.mp3', 'mungkin-nanti.jpg',
        $lrc$[00:01.23] Dan mungkin bila nanti kita 'kan bertemu lagi
[00:01.95] Satu pintaku jangan kau coba tanyakan kembali
[00:02.84] Rasa yang kutinggal mati
[00:03.70] Seperti hari kemarin saat semua disini
[00:05.46] Saat aku berkata
[00:11.59] 
[00:14.87] Mungkin yang terakhir kalinya
[00:20.17] 
[00:23.41] Sudahlah lepaskan semua
[00:27.92] 
[00:31.48] Kuyakin inilah waktunya
[00:36.17] 
[00:39.35] Mungkin saja kau bukan yang dulu lagi
[00:47.31] Mungkin saja rasa itu telah pergi
[00:53.72] 
[00:57.93] Dan mungkin bila nanti kita 'kan bertemu lagi
[01:05.31] Satu pintaku jangan kau coba tanyakan kembali
[01:13.67] Rasa yang kutinggal mati
[01:17.80] Seperti hari kemarin saat semua disini
[01:26.16] 
[02:33.40] Dan mungkin bila nanti kita 'kan bertemu lagi
[02:40.79] Satu pintaku jangan kau coba tanyakan kembali
[02:48.92] Rasa yang kutinggal mati
[02:53.23] Seperti hari kemarin saat semua disini
[02:58.34]$lrc$,
        '{}', 6340609, '135242b5db85b8ea86c5ffe38f3111e08e8246b80a0119a0daecd55852c8c9ba', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('61deb9e5-7e8c-565d-b56e-807cbf62f43f', 'Topeng', 'Peterpan', 'Bintang di Surga', 266,
        'topeng.mp3', 'topeng.low.mp3', 'topeng.jpg',
        $lrc$[00:29.06] 'Ku dapat melintas bumi
[00:32.67] 'Ku dapat merajai hari
[00:36.23] 'Ku dapat melukis langit
[00:39.84] 'Ku dapat buatmu berseri
[00:43.14] Tapi 'ku dapat melangkah pergi
[00:47.02] Bila kau tipu aku di sini
[00:50.67] 'Ku dapat melangkah pergi
[00:54.28] 'Ku dapat itu
[00:56.00] Tapi buka dulu topengmu
[01:00.14] Buka dulu topengmu
[01:03.60] Biar 'ku lihat warnamu
[01:07.37] 'Kan 'ku lihat warnamu
[01:10.90] 
[01:26.86] Kau dapat cerahkan aku
[01:30.37] Kau dapat buat 'ku berseri
[01:34.07] Kau dapat buat 'ku mati
[01:37.53] Kau dapat hitamkan pelangi
[01:40.80] Tapi 'ku dapat melangkah pergi
[01:44.83] Bila kau tipu aku di sini
[01:48.30] 'Ku dapat melangkah pergi
[01:51.92] 'Ku dapat itu
[01:53.83] Tapi buka dulu topengmu
[01:57.84] Buka dulu topengmu
[02:01.34] Biar 'ku lihat warnamu
[02:05.11] 'Kan 'ku lihat warnamu
[02:08.27] Tapi buka dulu topengmu
[02:12.38] Buka dulu topengmu
[02:15.86] Biar 'ku lihat warnamu
[02:19.59] 'Kan 'ku lihat warnamu
[02:22.57] Oh, buka dulu topengmu
[02:26.85] Buka dulu topengmu
[02:30.28] Biar 'ku lihat warnamu
[02:34.04] 'Kan 'ku lihat warnamu
[02:37.92] 
[03:20.62] Tapi buka dulu topengmu
[03:24.62] Buka dulu topengmu
[03:27.98] Biar 'ku lihat warnamu
[03:31.87] 'Kan 'ku lihat warnamu
[03:34.74] Oh, buka dulu topengmu
[03:38.96] Buka dulu topengmu
[03:42.45] Biar 'ku lihat warnamu
[03:46.24] 'Kan 'ku lihat warnamu
[03:50.70]$lrc$,
        '{}', 6505366, '352c224c7ace8dfb1e74c032585084eb3acf49f0f20f8391f365f759bc94f1e3', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('78d6e63c-ccff-5bab-87a3-d4c53e84b04f', 'Semua Tentang Kita', 'Peterpan', 'Taman Langit', 266,
        'semua-tentang-kita.mp3', 'semua-tentang-kita.low.mp3', 'semua-tentang-kita.jpg',
        $lrc$[00:45.64] Waktu terasa semakin berlalu
[00:55.26] Tinggalkan cerita tentang kita
[01:06.02] Akan tiada lagi kini tawamu
[01:15.32] 'Tuk hapuskan semua sepi di hati
[01:24.99] 
[01:28.03] Ada cerita tentang aku dan dia
[01:38.01] Dan kita bersama saat dulu kala
[01:48.07] Ada cerita tentang masa yang indah
[01:58.22] Saat kita berduka, saat kita tertawa
[02:09.22] 
[02:56.33] Teringat di saat kita tertawa bersama
[03:07.13] Ceritakan semua tentang kita
[03:17.13] 
[03:19.18] Ada cerita tentang aku dan dia
[03:29.05] Dan kita bersama saat dulu kala
[03:39.39] Ada cerita tentang masa yang indah
[03:49.24] Saat kita berduka, saat kita tertawa
[03:57.24]$lrc$,
        '{}', 6292162, 'fe66631b63d9347b9d88e35cf6a217b470fab2671340048fe4fac89ee6c63685', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('1025ba25-912c-5917-9e87-9ff56dc933e0', 'Yang Terdalam', 'Peterpan', 'Taman Langit', 197,
        'yang-terdalam.mp3', 'yang-terdalam.low.mp3', 'yang-terdalam.jpg',
        $lrc$[00:27.49] Kulepas semua yang kuinginkan
[00:33.33] 
[00:35.73] Tak akan kuulangi
[00:42.74] Maafkan jika kau kusayangi
[00:49.69] Dan bila ku menanti
[00:56.35] Pernahkah engkau coba mengerti?
[01:03.35] Lihatlah ku di sini
[01:08.12] 
[01:10.31] Mungkinkah jika aku bermimpi?
[01:17.50] Salahkah 'tuk menanti?
[01:22.54] 
[01:36.83] Takkan lelah aku menanti
[01:43.88] Takkan hilang cintaku ini
[01:50.86] Hingga saat kau tak kembali
[01:57.83] 'Kan kukenang di hati saja
[02:04.07] 
[02:47.81] Kau telah tinggalkan
[02:53.63] Hati yang terdalam
[03:00.99] Hingga tiada cinta
[03:06.37] Yang tersisa di jiwa
[03:11.26]$lrc$,
        '{}', 4652347, 'b3d76cb10e54dc0eadc49be5926c4f7954cea002018089e97fdb1cacfbcdc8b1', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('e58b5ac4-f25a-5dd9-9560-1db9ff5200e6', 'Separuh Aku', 'Noah', 'Seperti Seharusnya', 266,
        'separuh-aku.mp3', 'separuh-aku.low.mp3', 'separuh-aku.jpg',
        $lrc$[00:45.09] Dan terjadi lagi
[00:49.21] Kisah lama yang terulang kembali
[00:55.22] 
[00:57.62] Kau terluka lagi
[01:02.20] Dari cinta rumit yang kau jalani
[01:07.74] Aku ingin kau merasa
[01:14.05] Kamu mengerti aku mengerti kamu
[01:20.60] Aku ingin kau sadari
[01:26.52] Cintamu bukanlah dia
[01:31.82] Dengar laraku
[01:38.05] Suara hati ini memanggil namamu
[01:44.52] Kar'na separuh aku
[01:50.96] Dirimu
[01:56.80] 
[02:04.80] Ku ada di sini
[02:09.49] Pahamilah, kau tak pernah sendiri
[02:17.75] Kar'na aku s'lalu
[02:22.28] Di dekatmu saat engkau terjatuh
[02:27.89] Aku ingin kau merasa
[02:34.35] Kamu mengerti aku mengerti kamu
[02:40.54] Aku ingin kau pahami
[02:46.64] Cintamu bukanlah dia
[02:52.90] 
[02:54.94] Dengar laraku
[03:01.24] Suara hati ini memanggil namamu
[03:07.68] Kar'na separuh aku
[03:14.24] Dirimu, uh-oh
[03:20.62] Ah-ah, oh-oh
[03:26.97] Dengar laraku
[03:33.22] Suara hati ini memanggil namamu
[03:39.72] Kar'na separuh aku
[03:45.64] Menyentuh laramu
[03:52.66] Semua lukamu t'lah menjadi lirihku
[03:58.87] Kar'na separuh aku
[04:05.49] Dirimu
[04:08.98]$lrc$,
        '{}', 6389207, 'b8047eb4b35690215117dad0d100e697c0b8f76b29f09e99d61ca373a1b7e9af', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('8c2ba506-1a75-5f8e-ad30-c4ca90b3e823', 'Cinta Dalam Hati', 'Ungu', 'Melayang', 284,
        'cinta-dalam-hati.mp3', 'cinta-dalam-hati.low.mp3', 'cinta-dalam-hati.jpg',
        $lrc$[00:39.40] Mungkin ini memang jalan takdirku
[00:46.52] Mengagumi tanpa dicintai
[00:53.73] Tak mengapa bagiku
[00:57.24] Asal kau pun bahagia dalam hidupmu, dalam hidupmu
[01:07.75] Telah lama kupendam perasaan itu
[01:14.72] Menunggu hatimu menyambut diriku
[01:21.96] Tak mengapa bagiku
[01:25.48] Mencintaimu pun adalah bahagia untukku, bahagia untukku
[01:36.69] ♪
[01:39.46] Ku ingin kau tahu, diriku di sini menanti dirimu
[01:50.09] Meski kutunggu hingga ujung waktuku
[01:57.27] Dan berharap rasa ini 'kan abadi untuk selamanya
[02:07.45] Dan izinkan aku memeluk dirimu kali ini saja
[02:18.49] 'Tuk ucapkan, "S'lamat tinggal untuk s'lamanya"
[02:25.45] Dan biarkan rasa ini bahagia untuk sekejap saja
[02:36.72] ♪
[03:04.13] Ku ingin kau tahu, diriku di sini menanti dirimu
[03:14.82] Meski kutunggu hingga ujung waktuku
[03:21.88] Dan berharap rasa ini 'kan abadi untuk selamanya
[03:32.37] Dan izinkan aku memeluk dirimu kali ini saja
[03:42.95] 'Tuk ucapkan, "S'lamat tinggal untuk s'lamanya"
[03:50.16] Dan biarkan rasa ini bahagia untuk sekejap saja
[04:00.95] Wo-oh-oh (ha-ah-ha-ah)
[04:11.69] ♪
[04:33.54] Ha-ah-ha-ah
[04:37.63]$lrc$,
        '{}', 6271989, '674c7385d3a547c404cc3f84fe1ea05bd936d156ee1eebcefee40487d995205c', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('d34a0f19-e82f-5ca4-b330-7320b08c3346', 'Demi Waktu', 'Ungu', 'Melayang', 308,
        'demi-waktu.mp3', 'demi-waktu.low.mp3', 'demi-waktu.jpg',
        $lrc$[00:21.26] Aku yang tak pernah bisa lupakan dirinya
[00:28.34] Yang kini hadir di antara kita
[00:35.72] Namun ku juga takkan bisa menepis bayangmu
[00:43.24] Yang s'lama ini temani hidupku
[00:52.30] Maafkan aku menduakan cintamu
[01:00.01] Berat rasa hatiku tinggalkan dirinya
[01:07.11] Dan demi waktu yang bergulir di sampingmu
[01:14.83] Maafkanlah diriku sepenuh hatimu
[01:22.94] Seandainya bila ku bisa memilih
[01:34.39] Kalau saja waktu itu ku tak jumpa dirinya
[01:42.29] Mungkin semua takkan seperti ini
[01:49.78] Dirimu dan dirinya kini ada di hatiku
[01:57.15] Membawa aku dalam kehancuran
[02:06.21] Maafkan aku menduakan cintamu
[02:13.93] Berat rasa hatiku tinggalkan dirinya
[02:20.94] Dan demi waktu yang bergulir di sampingmu
[02:28.76] Maafkanlah diriku sepenuh hatimu
[02:36.70] Seandainya bila ku bisa memilih, hu-uh
[02:52.78] 
[03:14.49] Wo-ho-wo-oh
[03:16.61] Maafkan aku menduakan cintamu
[03:24.20] Berat rasa hatiku tinggalkan dirinya
[03:31.16] Dan demi waktu yang bergulir di sampingmu
[03:38.75] Maafkanlah diriku sepenuh hatimu
[03:45.99] Maafkan aku menduakan cintamu
[03:53.70] Berat rasa hatiku tinggalkan dirinya
[04:00.63] Dan demi waktu yang bergulir di sampingmu
[04:08.31] Maafkanlah diriku sepenuh hatimu
[04:15.76] Maafkan aku (oh, yeah-wo-oh, ho-oh-oh)
[04:30.69] Maafkan aku, hu-uh, hu-uh
[04:42.78]$lrc$,
        '{}', 7178939, 'cb01d5b57d81ff9c5270d4192ad363d21e500f596d74c16faee9ea8b0c2013cb', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('b76ba8c2-9d2c-5bb9-85ba-8ad0ca061fd5', 'Kekasih Gelapku', 'Ungu', 'Melayang', 285,
        'kekasih-gelapku.mp3', 'kekasih-gelapku.low.mp3', 'kekasih-gelapku.jpg',
        $lrc$[00:02.76] 'Ku mencintaimu lebih dari apa pun
[00:09.32] Meskipun tiada satu orang pun yang tahu
[00:17.15] 'Ku mencintaimu sedalam-dalam hatiku
[00:25.45] Meskipun engkau hanya kekasih gelapku
[00:40.98] 'Ku tahu 'ku takkan selalu ada untukmu
[00:42.07] Di saat engkau merindukan diriku
[00:43.26] 'Ku tahu 'ku takkan bisa memberikanmu waktu
[00:44.67] Yang panjang dalam hidupku
[00:51.56] Yakinlah bahwa engkau adalah cintaku
[00:59.32] Yang 'ku cari selama ini dalam hidupku
[01:07.21] Dan hanya padamu 'ku berikan sisa cintaku
[01:16.95] Yang panjang dalam hidupku
[01:24.34] Haa, hidupku, Haa
[01:37.38] 'Ku mencintaimu lebih dari apa pun
[01:44.05] Meskipun tiada satu orang pun yang tahu
[01:51.99] 'Ku mencintaimu sedalam-dalam hatiku
[02:00.62] Meskipun engkau hanya kekasih gelapku, oh
[02:44.48] Oh, 'ku mencintaimu lebih dari apa pun
[02:53.53] Meskipun tiada satu orang pun yang tahu
[02:56.78] 'Ku mencintaimu sedalam-dalam hatiku
[02:58.55] Meskipun engkau hanya kekasih gelapku
[03:01.73] 'Ku mencintaimu lebih dari apa pun
[03:09.37] Meskipun tiada satu orang pun yang tahu
[03:17.07] 'Ku mencintaimu sedalam-dalam hatiku
[03:26.65] Meskipun engkau hanya kekasih gelapku
[03:39.36] Kekasih gelapku, oh
[03:51.06]$lrc$,
        '{}', 6653291, '3390b6f9504843f17b2cb5bc1ba6fd6bf8c6c5f510d0766dc8666d69e95b5555', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('b23c78c4-5682-5ba7-b1dd-41bd5ad64c03', 'Tercipta Untukku', 'Ungu', 'Melayang', 264,
        'tercipta-untukku.mp3', 'tercipta-untukku.low.mp3', 'tercipta-untukku.jpg',
        $lrc$[00:18.85] Menatap indahnya senyuman di wajahmu
[00:25.33] Membuatku terdiam dan terpaku
[00:32.66] Mengerti akan hadirnya cinta terindah
[00:39.24] Saat kau peluk mesra tubuhku, oh
[00:50.41] Banyak kata
[00:56.36] Yang tak mampu kuungkapkan
[01:02.28] Kepada dirimu
[01:09.32] Aku ingin engkau s'lalu
[01:16.18] Hadir dan temani aku
[01:23.15] Di setiap langkah yang meyakiniku
[01:30.11] Kau tercipta untukku, s'panjang hidupku
[01:42.01] 
[02:15.34] Aku ingin engkau s'lalu
[02:22.31] Hadir dan temani aku
[02:29.38] Di setiap langkah yang meyakiniku
[02:36.29] Kau tercipta untukku
[02:43.19] Meski waktu akan mampu
[02:50.09] Memanggil s'luruh ragaku
[02:57.02] Ku ingin kau tahu, ku s'lalu milikmu
[03:04.03] Yang mencintaimu s'panjang hidupku
[03:10.98] Aku ingin engkau s'lalu
[03:17.96] Hadir dan temani aku
[03:24.94] Di setiap langkah yang meyakiniku
[03:31.91] Kau tercipta untukku, wo-wo-wo-ho-ah
[03:38.79] Meski waktu akan mampu
[03:45.82] Memanggil s'luruh ragaku
[03:52.79] Ku ingin kau tahu, ku s'lalu milikmu
[03:59.66] Yang mencintaimu
[04:08.82] Wo-oh-oh
[04:15.72]$lrc$,
        '{}', 5721434, '2b0c5ebca2ef59ba39b2ed1388131b16de69a0550ba2135dd5b58201287b526b', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('f8407425-9720-549a-b245-8665618712c7', 'Andai Ku Tahu', 'Ungu', 'Melayang', 288,
        'andai-ku-tahu.mp3', 'andai-ku-tahu.low.mp3', 'andai-ku-tahu.jpg',
        $lrc$[00:09.78] Andai ku tahu
[00:14.66] Kapan tiba ajalku
[00:20.29] Ku akan memohon
[00:23.97] Tuhan, tolong panjangkan umurku
[00:30.15] Andai ku tahu (ku tahu)
[00:34.98] Kapan tiba masaku
[00:40.04] Ku akan memohon
[00:44.22] Tuhan, jangan Kau ambil nyawaku
[00:50.82] Aku takut
[00:54.28] Akan semua dosa-dosaku
[01:00.77] Aku takut
[01:04.64] Dosa yang terus membayangiku
[01:12.01] 
[01:30.56] Andai ku tahu
[01:34.95] Malaikat-Mu 'kan menjemputku
[01:41.14] Izinkan aku
[01:45.00] Mengucap kata taubat pada-Mu
[01:51.26] Aku takut
[01:55.01] Akan semua dosa-dosaku
[02:02.27] Aku takut
[02:05.03] Dosa yang terus membayangiku
[02:11.58] Ampuni aku
[02:15.31] Dari segala dosa-dosaku
[02:21.64] Ampuni aku
[02:25.22] Menangis, ku bertaubat pada-Mu
[02:32.51] Aku manusia (aku manusia)
[02:37.06] Yang takut neraka
[02:42.36] Namun aku juga (namun aku juga)
[02:47.25] Tak pantas di surga
[02:54.91] Andai ku tahu (ku tahu)
[02:59.17] Kapan tiba ajalku
[03:04.72] Izinkan aku
[03:09.19] Mengucap kata taubat pada-Mu
[03:15.33] Aku takut
[03:18.92] Akan semua dosa-dosaku
[03:25.77] Aku takut
[03:29.19] Dosa yang terus membayangiku
[03:35.50] Ampuni aku
[03:39.21] Dari segala dosa-dosaku
[03:45.72] Ampuni aku
[03:49.22] Menangis, ku bertaubat pada-Mu
[03:56.20] Ha-ah-ah, ha-ah-ah
[04:01.19] Ha-ah-ah, ha-ah-ah-ah
[04:05.96] Ha-ah-ah, ha-ah-ah
[04:11.16] Ha-ah-ah, ha-ah-ah-ah
[04:15.04]$lrc$,
        '{}', 6768265, 'c989feb5c9ba484520a3bd6cb52b5cef398c186c86ce7b8bee26c8c69463f173', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('bb2c8f72-839a-5b84-a625-23472e6ccce0', 'Hati Yang Kau Sakiti', 'Rossa', 'Tegar', 245,
        'hati-yang-kau-sakiti.mp3', 'hati-yang-kau-sakiti.low.mp3', 'hati-yang-kau-sakiti.jpg',
        $lrc$[00:27.40] Jangan pernah katakan bahwa
[00:30.32] Cintamu hanyalah untukku
[00:33.49] Kar'na kini kau telah membaginya
[00:39.26] Maafkan jika memang kini
[00:42.32] Harus kutinggalkan dirimu
[00:45.43] Kar'na hatiku s'lalu kau lukai
[00:51.45] Tak ada lagi yang bisa kulakukan tanpamu
[00:57.30] Ku hanya bisa mengatakan apa yang kurasa
[01:05.11] Ku menangis membayangkan
[01:11.54] Betapa kejamnya dirimu atas diriku
[01:17.20] Kau duakan cinta ini
[01:21.35] Kau pergi bersamanya, ho-wo
[01:29.22] Ku menangis melepaskan
[01:35.77] Kepergian dirimu dari sisi hidupku
[01:41.01] Harus s'lalu kau tahu
[01:44.93] Akulah hati yang telah kau sakiti
[01:53.70] 
[01:59.02] Hu-uh-uh-uh
[02:07.24] 
[02:17.63] Maafkan jika memang kini
[02:20.51] Harus kutinggalkan dirimu
[02:23.54] Kar'na hatiku s'lalu kau lukai
[02:29.69] Tak ada lagi yang bisa kulakukan tanpamu
[02:35.61] Ku hanya bisa mengatakan apa yang kurasa
[02:43.49] Ku menangis membayangkan
[02:49.58] Betapa kejamnya dirimu atas diriku
[02:55.05] Kau duakan cinta ini
[02:59.14] Kau pergi bersamanya, ho-oh-wo
[03:06.79] Ku menangis melepaskan
[03:13.04] Kepergian dirimu dari sisi hidupku
[03:18.41] Harus s'lalu kau tahu
[03:22.09] Akulah hati yang telah kau sakiti
[03:30.15] Ku menangis, ha-wo-oh
[03:41.92] Harus s'lalu kau tahu
[03:45.42] Akulah hati yang telah, ha-ah
[03:55.34] Kau sakiti
[03:59.74]$lrc$,
        '{}', 5717527, '08b3f3144ecf544d0be3f77cd5dba49175f7e5aad1d1fadf218d06cfab809111', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('00a2c734-c21b-5377-92fb-6f06fb094c12', 'Terlalu Cinta', 'Rossa', 'Yang Terpilih', 246,
        'terlalu-cinta.mp3', 'terlalu-cinta.low.mp3', 'terlalu-cinta.jpg',
        $lrc$[00:06.14] Jangan dekat atau jangan datang kepadaku lagi
[00:13.78] Aku semakin tersiksa karena tak memilikimu
[00:22.50] Kucoba jalani hari dengan pengganti dirimu
[00:30.88] Tapi hatiku selalu berpihak lagi padamu
[00:39.18] Mengapa semua ini terjadi kepadaku
[00:47.15] Tuhan maafkan diri ini
[00:54.44] Yang tak pernah bisa menjauh dari angan tentangnya
[01:05.19] Namun apalah daya ini
[01:12.04] Bila ternyata sesungguhnya
[01:14.43] 
[01:17.31] Aku terlalu cinta dia
[01:25.99] 
[01:31.69] Tapi hatiku selalu berpihak lagi padamu
[01:39.35] Mengapa semua ini terjadi kepadaku
[01:47.02] Tuhan maafkan diri ini
[01:54.32] Yang tak pernah bisa
[01:57.54] Menjauh dari angan tentangnya
[02:04.98] Namun apalah daya ini
[02:11.95] Bila ternyata sesungguhnya
[02:17.08] Aku terlalu cinta dia
[02:30.10] 
[02:46.64] Mengapa semua ini terjadi kepadaku
[02:54.64] Tuhan maafkan diri ini
[03:01.99] Yang tak pernah bisa
[03:05.19] Menjauh dari angan tentangnya
[03:12.65] Namun apalah daya ini
[03:19.34] Bila ternyata sesungguhnya
[03:24.21] Aku terlalu cinta dia
[03:32.94] 
[03:38.13] Aku terlalu cinta dia
[03:46.04]$lrc$,
        '{}', 5681410, '5ac91368baa74ed8f7cda2cb71c75da8905793c9627c5b4fbcfbd9e220541ac4', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('86770484-c159-507b-a965-3b7fd270538a', 'Pudar', 'Rossa', 'Yang Terpilih', 181,
        'pudar.mp3', 'pudar.low.mp3', 'pudar.jpg',
        $lrc$[00:20.70] Kurasakan pudar dalam hatiku
[00:23.45] Rasa cinta yang ada untuk dirimu
[00:26.82] Kulelah dengan semua yang ada
[00:30.52] Inginku lepas semua
[00:33.54] Setan dalam hati ikut bicara
[00:37.08] Bagaimana kalau kuselingkuh saja
[00:40.44] Kupunya banyak teman lelaki
[00:43.78] Sepertinya ku kan bahagia
[00:48.24] Mestinya kau cari pengganti diriku saja
[00:55.15] Karena kita sudah tak saling bicara
[01:01.79] Pastikan cerita tentang kita
[01:06.40] Yang telah lalu
[01:08.86] Hanya ada dalam ingatan hatimu
[01:15.54] Maafkan aku jika kau kecewa
[01:19.82] Cintamu bukanlah untuk diriku
[01:23.24] Jika memang semua kan jadi cerita
[01:26.76] Kutahu kau semakin terluka
[01:29.89] 
[02:07.25] Mestinya kau cari pengganti diriku saja
[02:13.56] Karena kita sudah tak saling bicara
[02:20.50] Pastikan cerita tentang kita
[02:25.16] Yang telah lalu
[02:27.50] Hanya ada dalam
[02:30.49] Ingatan hatimu
[02:34.87] (Kurasa)
[02:35.79] Kurasakan pudar dalam hatiku
[02:39.08] Rasa cinta yang ada untuk dirimu
[02:42.43] Kulelah dengan semua yang ada
[02:45.53] Inginku lepas semua
[02:49.07] Setan dalam hati ikut bicara
[02:52.47] Kalau kuselingkuh saja
[02:56.05] Kupunya banyak Teman lelaki
[02:59.27] Sepertinya ku kan bahagia
[03:03.52]$lrc$,
        '{}', 4239952, 'c8829673f8c21d8e6b9d563ef6e8ecee161f9880e4ac10f32cb77aa47c854c47', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('f8d3810a-302b-557f-b05a-920fc6348ad3', 'Bukan Cinta Biasa', 'Afgan', 'Bukan Cinta Biasa', 251,
        'bukan-cinta-biasa.mp3', 'bukan-cinta-biasa.low.mp3', 'bukan-cinta-biasa.jpg',
        $lrc$[00:12.69] Kali ini kusadari
[00:26.43] Aku telah jatuh cinta
[00:33.48] Dari hatiku terdalam
[00:39.76] Sungguh, aku cinta padamu, ho-oh
[00:48.63] Cintaku bukanlah cinta biasa
[01:00.68] Jika kamu yang memiliki
[01:06.37] Dan kamu yang temaniku seumur hidupku, oh
[01:17.76] T'rimalah pengakuanku
[01:30.07] Percayalah kepadaku
[01:36.46] Semua ini kulakukan
[01:43.35] Karena kamu memang untukku
[01:52.37] Cintaku bukanlah cinta biasa
[02:00.02] Jika kamu yang memiliki
[02:06.09] Dan kamu yang temaniku seumur hidupku, oh
[02:18.54] Seumur hidupku
[02:25.96] Uh-oh, uh-oh, uh-oh-oh
[02:44.84] Hu-uh
[02:48.18] Cintaku bukanlah cinta biasa
[02:57.73] Jika kamu yang memiliki
[03:03.53] Dan kamu yang temaniku seumur hidupku, wo-wo-wo-uh
[03:16.65] Cintaku bukan cinta biasa, oh
[03:25.81] Jika kamu yang mempunyai
[03:32.98] Dan kamu yang temaniku seumur hidupku
[03:43.88] T'rimalah pengakuanku
[03:56.52]$lrc$,
        '{}', 5526547, 'e8dd55a780c150ed8cadbc0b3b7e3a143c4bddd7a6f7e25e2f98f18ede281e1f', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('30d1a5d5-8a3e-5942-a84c-4aca36635fc4', 'Sadis', 'Afgan', 'The One', 201,
        'sadis.mp3', 'sadis.low.mp3', 'sadis.jpg',
        $lrc$[00:00.72] Terlalu sadis caramu
[00:08.13] Menjadikan diriku
[00:14.89] Pelampiasan cintamu
[00:18.98] Agar dia kembali padamu
[00:24.47] Tanpa perduli sakitnya aku
[00:32.55] Tega niannya caramu
[00:39.61] Menyingkirkan diriku
[00:46.73] Dari percintaan ini
[00:50.74] Agar dia kembali padamu
[00:56.47] Tanpa perduli sakitnya aku
[01:03.89] Semoga Tuhan membalas semua yang terjadi
[01:10.78] Kepadaku suatu saat nanti
[01:17.90] Hingga kau sadari sesungguhnya yang kau punya
[01:24.69] Hanya aku tempatmu kembali
[01:31.26] Sebagai cintamu, oh-oh
[01:47.54] Hanya aku tempatmu kembali
[01:52.31] 
[02:07.40] Semoga Tuhan membalas semua yang terjadi
[02:14.20] Kepadaku suatu saat nanti
[02:21.44] Hingga kau sadari sesungguhnya yang kau punya
[02:28.11] Hanya aku tempatmu kembali
[02:35.77] 
[02:49.96] Hingga kau sadari sesungguhnya yang kau punya
[02:56.59] Hanya aku, wo-wo
[03:03.18] Sebagai cintamu
[03:13.50]$lrc$,
        '{}', 4684781, 'c324af3aa91f435f017627651cd0eb18f469a9432abe550065b22ecf361dead7', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('95ae2394-8fe9-54b4-99fc-57f699e30097', 'Jodoh Pasti Bertemu', 'Afgan', 'The One', 247,
        'jodoh-pasti-bertemu.mp3', 'jodoh-pasti-bertemu.low.mp3', 'jodoh-pasti-bertemu.jpg',
        $lrc$[00:06.69] Andai engkau tahu betapa ku mencinta
[00:21.22] Selalu menjadikanmu isi dalam doaku
[00:35.59] Ku tahu tak mudah menjadi yang kau pinta
[00:49.38] Ku pasrahkan hatiku takdir kan menjawabnya
[01:02.11] Jika aku bukan jalanmu
[01:10.28] Ku berhenti mengharapkanmu
[01:16.04] Jika aku memang tercipta untukmu
[01:24.47] Ku kan memilikimu jodoh pasti bertemu
[01:39.54] Andai engkau tahu betapa ku mencinta
[01:53.05] Ku pasrahkan hatiku takdir kan menjawabnya
[02:05.50] Jika aku bukan jalanmu
[02:13.58] Ku berhenti mengharapkanmu
[02:19.54] Jika aku memang tercipta untukmu
[02:27.90] Ku kan memilikimu jodoh pasti bertemu
[02:51.07] Jika aku bukan jalanmu
[02:59.24] Ku berhenti mengharapkanmu
[03:05.29] Jika aku memang tercipta untukmu
[03:13.57] Ku kan memilikimu (jika aku bukan jalanmu)
[03:24.10] Ku berhenti mengharapkanmu
[03:29.90] Jika aku memang tercipta untukmu
[03:40.43] Ku kan memilikimu jodoh pasti bertemu$lrc$,
        '{}', 5985508, '2a010f93c7a74fdda5ae699bf3804cc8b92347c1db7f8f20af8e7a3db8d74872', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('33a4cae5-8f9b-5c1c-822a-2175294e5b0d', 'Kasih Tak Sampai', 'Padi', 'Save My Soul', 293,
        'kasih-tak-sampai.mp3', 'kasih-tak-sampai.low.mp3', 'kasih-tak-sampai.jpg',
        $lrc$[00:28.27] Indah, terasa indah
[00:34.19] Bila kita terbuai dalam alunan cinta
[00:40.60] Sedapat mungkin terciptakan rasa
[00:47.54] Keinginan saling memiliki
[00:53.90] Namun bila itu semua
[01:00.37] Dapat terwujud dalam satu ikatan cinta
[01:07.56] Tak semudah seperti yang pernah terbayang
[01:14.47] Menyatukan perasaan kita
[01:21.37] Tetaplah menjadi bintang di langit
[01:27.53] Agar cinta kita akan abadi
[01:34.00] Biarlah sinarmu tetap menyinari alam ini
[01:41.43] Agar menjadi saksi cinta kita berdua
[01:50.07] 
[01:54.80] Berdua
[01:58.98] 
[02:01.72] Sudah, terlambat sudah
[02:07.53] Kini semua harus berakhir
[02:14.34] Mungkin inilah jalan yang terbaik
[02:21.14] Dan kita mesti relakan kenyataan ini
[02:27.41] 
[02:30.41] Tetaplah menjadi bintang di langit
[02:37.46] Agar cinta kita akan abadi
[02:44.28] Biarlah sinarmu tetap menyinari alam ini
[02:51.36] Agar menjadi saksi cinta kita berdua
[03:00.09] 
[03:04.89] Berdua
[03:08.84] 
[04:06.17] Menjadi saksi kita berdua
[04:12.35]$lrc$,
        '{}', 6120406, '41b32a281a1e4e5fcd03c1b134e51276d1cd20c3eecbb8b6b5135f3dcd588085', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('53bd7d07-66a4-5f07-aa02-c730218aa637', 'Menanti Sebuah Jawaban', 'Padi', 'Sobat', 278,
        'menanti-sebuah-jawaban.mp3', 'menanti-sebuah-jawaban.low.mp3', 'menanti-sebuah-jawaban.jpg',
        $lrc$[00:06.12] Aku tak bisa luluhkan hatimu
[00:12.51] Dan aku tak bisa menyentuh cintamu
[00:19.75] Seiring jejak kakiku bergetar
[00:26.74] Aku t'lah terpagut oleh cintamu
[00:33.79] Menelusup hariku dengan harapan
[00:40.86] Namun kau masih terdiam membisu
[00:45.81] 
[00:53.99] Sepenuhnya aku ingin memelukmu
[01:00.72] Mendekap penuh harapan 'tuk mencintaimu
[01:07.98] Setulusnya aku akan terus menunggu
[01:15.04] Menanti sebuah jawaban 'tuk memilikimu
[01:21.36] 
[01:23.48] Betapa pilunya rindu menusuk jiwaku
[01:30.85] Semoga kau tahu isi hatiku
[01:37.83] Dan seiring waktu yang terus berputar
[01:44.87] Aku masih terhanyut dalam mimpiku
[01:51.54] 
[01:54.77] Sepenuhnya aku ingin memelukmu
[02:01.25] Mendekap penuh harapan 'tuk mencintaimu
[02:08.36] Setulusnya aku akan terus menunggu
[02:15.47] Menanti sebuah jawaban 'tuk memilikimu
[02:21.96] 
[03:09.05] Sepenuhnya aku ingin memelukmu
[03:15.96] Mendekap penuh harapan 'tuk mencintaimu
[03:23.12] Setulusnya aku akan terus menunggu
[03:30.29] Menanti sebuah jawaban 'tuk memilikimu
[03:37.43] Sepenuhnya aku ingin memelukmu
[03:44.55] Mendekap penuh harapan 'tuk mencintaimu
[03:52.04] Setulusnya aku akan terus menunggu
[03:58.98] Menanti sebuah jawaban 'tuk memilikimu
[04:07.33] Aku tak bisa luluhkan hatimu
[04:14.32] Dan aku tak bisa menyentuh cintamu
[04:20.70]$lrc$,
        '{}', 6363408, 'fc8df6222d55d9c98ac9ec313076ac970e2ea179699fb17568b6da0888ec6008', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('0cd30a2e-9752-5b06-91c2-aeffebc516f1', 'Sobat', 'Padi', 'Sobat', 325,
        'sobat.mp3', 'sobat.low.mp3', 'sobat.jpg',
        $lrc$[00:17.81] Sobat, aku sungguh tak mengerti
[00:24.57] Semua ini bisa terjadi
[00:30.32] Setelah perkenalan itu, aku terhanyut
[00:36.33] Aku sebenar-benarnya tak kuasa
[00:44.63] Mendambakannya
[00:51.38] Merindukannya
[00:57.85] Ku tahu dia milikmu tercinta
[01:04.39] Sebagai kembang yang kau pilih
[01:10.04] Namun, hatiku-hatinya mengisyaratkan rasa
[01:16.29] Ingin memetik, merangkai, menjadikan ikatan abadi, oh-ho-ho-ho
[01:24.47] Mendambakannya
[01:30.88] Merindukannya
[01:36.48] Oh, Sobat, maafkan aku mencintainya
[01:42.50] Aku tak bermaksud membuatmu sungguh tak berarti
[01:49.43] Oh, Sobat, maafkan aku mencintainya
[01:55.87] Aku tak bermaksud membuatmu sungguh tak berarti
[02:04.38] 
[02:10.56] Mencoba menahan himpitan rasa itu
[02:17.16] Merajam keruhnya jiwaku
[02:22.81] Ternyata hidupku dan dirinya terikat rasa tulus
[02:28.74] Takkan menyusutkan pelukku dan rindunya
[02:37.02] Mendambakannya
[02:43.87] Merindukannya
[02:49.11] Oh, Sobat, maafkan aku mencintainya
[02:55.35] Aku tak bermaksud membuatmu sungguh tak berarti
[03:02.18] Oh, Sobat, maafkan aku mencintainya
[03:08.43] Aku tak bermaksud membuatmu sungguh tak berarti
[03:15.99] Oh-ho-oh-oh (oh-oh)
[03:19.75] Oh-oh-oh (oh-oh)
[03:22.86] Oh-oh-oh-ho-oh-oh
[03:30.75] 
[04:03.11] Mendambakannya
[04:09.88] Merindukannya
[04:15.27] Oh, Sobat, maafkan aku mencintainya
[04:21.29] Aku tak bermaksud membuatmu sungguh tak berarti
[04:28.22] Oh, Sobat, maafkan aku mencintainya
[04:34.60] Aku tak bermaksud membuatmu sungguh tak berarti
[04:41.92] Oh-ho-oh-oh-oh
[04:48.60] Oh-ho-oh-oh-oh
[04:55.57] (Oh-oh, oh-oh, oh-oh-oh)
[05:02.52] (Oh-oh, oh-oh, oh-oh-oh)
[05:09.13]$lrc$,
        '{}', 7289411, '8c991ccbc3906fae55259e9851124f459e9e6d74c1ff0d3d9594f6f9fc234bd5', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('19688290-f29d-5569-9119-7dd2831ef55e', 'Cari Pacar Lagi', 'ST12', 'P.U.S.P.A', 212,
        'cari-pacar-lagi.mp3', 'cari-pacar-lagi.low.mp3', 'cari-pacar-lagi.jpg',
        $lrc$[00:07.51]Cintaku, cintaku padamu
[00:11.32]Tak besar seperti dulu
[00:15.49]Kamu kok begitu menilai cintaku
[00:19.27]Begitu rendah di matamu?
[00:24.25]Sayangku, sayangku padamu
[00:27.34]Tak indah seperti dulu
[00:31.41]Maumu begini, maumu begitu
[00:35.55]Tak pernah engkau hargai aku
[00:40.10]Oh-oh, I am sorry
[00:43.28]Ku tak akan love you lagi
[00:48.86]Kupeluk, memeluk dirimu
[00:52.68]Tak hangat seperti dulu
[00:56.44]Ku jadi selingkuh kar'na kau selingkuh
[01:00.68]Biar sama-sama kita selingkuh
[01:05.22]Oh-oh, I am sorry
[01:07.55]Ku tak akan love you lagi
[01:11.96]Biar kuputuskan saja
[01:16.11]Ku tak mau hatiku terluka
[01:20.35]Lebih baik kucukupkan saja
[01:24.35]Ku tak mau batinku tersiksa
[01:28.53]Jangan kau s'lalu merasa
[01:32.48]Wanita bukan dirimu saja
[01:36.54]Lebih baik kuputuskan saja
[01:40.79]Cari pacar lagi
[02:01.12]Oh, yeah
[02:03.14]Sya-na-na-na-na-na
[02:13.08]Sya-na-na-na-na-na-na-na
[02:17.05]Biar kuputuskan saja
[02:21.53]Ku tak mau hatiku terluka
[02:25.33]Lebih baik kucukupkan saja
[02:29.48]Ku tak mau batinku tersiksa
[02:33.65]Jangan kau s'lalu merasa
[02:37.75]Wanita bukan dirimu saja
[02:41.77]Lebih baik kuputuskan saja
[02:45.82]Cari pacar lagi, wo
[02:49.71]Biar kuputuskan saja
[02:53.81]Ku tak mau hatiku terluka
[02:57.64]Lebih baik kucukupkan saja
[03:01.76]Ku tak mau batinku tersiksa
[03:05.72]Jangan kau s'lalu merasa
[03:09.82]Wanita bukan dirimu saja
[03:14.23]Lebih baik kuputuskan saja
[03:18.11]Cari pacar lagi, wo-oh
[03:22.37]Cari pacar lagi, wo-oh
[03:26.12]Cari pacar lagi$lrc$,
        '{}', 5017115, 'b0fce4d86076e17765064970c109fbaf898d9fc978431b4a9a17d4bac6ca1572', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('5a756f51-6406-5a70-8a28-b43a94dfa371', 'Rasa Yang Tertinggal', 'ST12', 'P.U.S.P.A', 246,
        'rasa-yang-tertinggal.mp3', 'rasa-yang-tertinggal.low.mp3', 'rasa-yang-tertinggal.jpg',
        $lrc$[00:14.13] Bila asmaraku t'lah tiba
[00:21.05] Merenggut nafas di jiwa
[00:25.54] Itu dia yang datang hadirkan cinta
[00:31.60] Menyebar ke dalam rasa
[00:41.56] Dapatkah ku mengatakannya?
[00:46.37] Perasaan yang kupunya
[00:53.51] Untuk dia mestinya kuungkapkan saja
[00:59.18] 'Tuk dapat jawaban darinya
[01:07.16] Dapatkah aku memeluknya?
[01:10.81] Menjadikan bintang di surga
[01:14.23] Memberikan warna yang bisa menjadikan indah
[01:20.12] Aku tak mampu mengatakan
[01:24.67] Aku tak mampu 'tuk mengungkapkan
[01:28.19] Hingga sampai saat ini perasaan t'lah tertinggal
[01:32.69] Dapatkah dia merasakan?
[01:43.59] Satu nafas yang tersimpan
[01:48.52] Itu bukan cinta sekedar cinta biasa
[01:55.94] Yang sesaat dan t'rus hilang
[02:01.89] Dapatkah aku memeluknya?
[02:05.56] Menjadikan bintang di surga
[02:09.34] Memberikan warna yang bisa menjadikan indah
[02:15.41] Aku tak mampu mengatakan
[02:19.19] Aku tak mampu 'tuk mengungkapkan
[02:22.82] Hingga sampai saat ini perasaan t'lah tertinggal
[02:56.49] Dapatkah aku memeluknya?
[03:00.95] Menjadikan bintang di surga
[03:04.13] Memberikan warna yang bisa menjadikan indah
[03:10.52] Aku tak mampu 'tuk mengatakan
[03:13.93] Aku tak mampu 'tuk mengungkapkan
[03:17.79] Hingga sampai saat ini perasaanku t'lah tertinggal
[03:24.37] Dapatkah aku memeluknya?
[03:27.85] Kujadikan bintang-bintang di surga
[03:31.25] Memberikan warna yang bisa
[03:34.41] Dan teruslah bisa menjadikan indah
[03:52.66]$lrc$,
        '{}', 5840602, '7fc271d5e3426d21707e2f78135ae4cc7d13298fcb7c7b30514b96b4eba07bac', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('d839575c-d950-5b3f-8339-0080825b0167', 'Asal Kau Bahagia', 'Armada', 'Maju Terus Pantang Mundur', 245,
        'asal-kau-bahagia.mp3', 'asal-kau-bahagia.low.mp3', 'asal-kau-bahagia.jpg',
        $lrc$[00:15.29] Yang, kemarin ku melihatmu
[00:21.54] Kau bertemu dengannya
[00:29.41] Kurasa sekarang kau masih
[00:35.80] Memikirkan tentang dia
[00:43.75] Apa kurangnya aku di dalam hidupmu?
[00:49.92] Hingga kau curangi aku
[00:57.92] Katakanlah sekarang bahwa kau tak bahagia
[01:04.94] Aku punya ragamu tapi tidak hatimu
[01:12.28] Kau tak perlu berbohong, kau masih menginginkannya
[01:19.14] Ku rela kau dengannya, asalkan kau bahagia
[01:29.88] Yang, kurasa sekarang kau masih
[01:36.14] Memikirkan tentang dia
[01:44.04] Apa kurangnya aku di dalam hidupmu?
[01:50.29] Hingga kau curangi aku
[01:58.39] Katakanlah sekarang bahwa kau tak bahagia
[02:05.55] Aku punya ragamu tapi tidak hatimu
[02:12.64] Kau tak perlu berbohong, kau masih menginginkannya
[02:19.71] Ku rela kau dengannya, asalkan kau bahagia
[02:32.01] 
[02:51.53] Oh-oh-uh
[02:55.66] 
[02:58.76] Katakanlah sekarang bahwa kau tak bahagia
[03:05.85] Aku punya ragamu tapi tidak hatimu
[03:12.95] Kau tak perlu berbohong, kau masih menginginkannya
[03:20.20] Ku rela kau dengannya, asalkan kau bahagia
[03:29.46] Oh, oh-uh
[03:33.80] Asalkan kau bahagia
[03:46.09]$lrc$,
        '{}', 5309059, '0f7234f536643b994cafbe446ee27cf17b5f126f7117c0a99fbb69d0ea93dd71', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('c9372fef-97f6-540e-8e4b-f067f9ff8868', 'Pergi Pagi', 'Armada', 'Maju Terus Pantang Mundur', 213,
        'pergi-pagi.mp3', 'pergi-pagi.low.mp3', 'pergi-pagi.jpg',
        $lrc$[00:09.98] (Ha-ah-ah-ah)
[00:16.60] 
[00:19.94] Aku sayang padamu
[00:23.27] Aku cinta padamu
[00:26.16] Semua 'kan kulakukan
[00:29.51] Demi kebahagiaanmu
[00:33.09] Tak pernah kukeluhkan
[00:36.14] Walau rintangan menghadang
[00:39.73] Panas-hujan begini
[00:42.87] Makanan sehari-hari
[00:45.53] Kurela pergi pagi pulang pagi
[00:52.14] Hanya untuk mengais rezeki
[00:58.65] Doakan saja aku pergi
[01:05.13] Semoga pulang dompetku terisi
[01:12.79] Kamu tak perlu resah (resah)
[01:16.10] Aku sedang berusaha
[01:19.20] Demi kebahagiaan
[01:22.47] Kamu yang aku sayangi
[01:25.87] Tak pernah kukeluhkan (ya, ya-ya-ya-ya)
[01:29.24] Walau rintangan menghadang (ya-ya-ya)
[01:32.54] Panas-hujan begini (ya-ya-ya-ya)
[01:35.15] Makanan sehari-hari (kurela, kurela)
[01:38.53] Kurela pergi pagi pulang pagi
[01:45.08] Hanya untuk mengais rezeki
[01:51.68] Doakan saja aku pergi
[01:58.20] Semoga pulang dompetku terisi
[02:03.24] 
[02:05.53] 
[02:21.35] (Aku rela ditinggal pergi pagi pulang pagi)
[02:28.00] (Kar'na kamu mencari rezeki) Ho-oh-oh
[02:34.38] Kau doakan saja aku pergi
[02:41.37] Semoga pulang dompetku terisi
[02:47.87] Aku rela pergi pagi pulang pagi
[02:54.57] Hanya untuk mengais rezeki
[03:00.33] Kau doakan saja aku pergi
[03:07.60] Semoga pulang dompetku terisi
[03:14.23] Semoga pulang dompetku terisi
[03:20.90] Dan semoga kau tak ngambek lagi
[03:25.41]$lrc$,
        '{}', 5191000, '1d97344962f93e1f584a417c77bcbfe2f32f91a5789892f1dfc2debbe381f6ed', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('730b3a90-044e-5efc-bce9-9d56ec24fd41', 'Katakan Sejujurnya', 'Armada', 'Maju Terus Pantang Mundur', 219,
        'katakan-sejujurnya.mp3', 'katakan-sejujurnya.low.mp3', 'katakan-sejujurnya.jpg',
        $lrc$[00:20.60] Kalau dulu kita tak bertemu
[00:25.60] 
[00:28.54] Takkan pernah ku rasakan artinya rindu
[00:33.54] 
[00:36.60] Kalau kita dulu tak kenal
[00:43.47] Takkan pernah ku rasakan jatuh cinta
[00:51.16] Kau berikan aku cinta
[00:55.27] Dan semua yang terindah
[00:59.07] Namun hanya sehari saja
[01:08.53] Katakanlah katakan sejujurnya
[01:16.90] Apa mungkin kita bersatu
[01:24.03] Kalau tak mungkin lagi hujan
[01:28.40] Menyejukkan hati kita
[01:32.42] Untuk apa kau dan aku bersatu
[01:39.23] Kalau tak mungkin lagi kita
[01:43.44] Bercerita tentang cinta
[01:47.14] Biarkanlah ku pergi jauh
[01:55.14] 
[02:22.31] Katakan sayang, katakan sejujurnya
[02:28.31] 
[02:30.86] Kalau memang hatimu tak sayang
[02:36.41] 
[02:38.98] Mengapa dulu kau kirim surat padaku
[02:40.76] Sampul biru tertulis namaku
[02:42.00] Serasa terbang seluruh jiwa ragaku
[02:43.48] Namun apa yang terjadi
[02:45.15] Kau hancurkan semua mimpi
[02:46.28] Yang menyakitkan hati ini
[02:47.24] Katakanlah katakan sejujurnya
[02:47.62] Apa mungkin kita bersatu
[02:47.82] Kalau tak mungkin lagi hujan
[02:48.08] Menyejukkan hati kita
[02:48.27] Untuk apa kau dan aku bersatu
[02:48.44] Kalau tak mungkin lagi kita
[02:49.06] Bercerita tentang cinta
[02:49.25] Biarkanlah ku pergi jauh
[02:49.44] Kalau tak mungkin lagi kita
[02:49.60] Menyanyikan lagu cinta
[02:49.76] Untuk apa aku di sini, ku disini
[02:50.01]$lrc$,
        '{}', 4792414, '51b023669eb54af87a58e98c3dac0c9786789c0bb62213daaca65da1a7a242e6', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('2731dfaf-bbd8-5af6-95ba-62418cdc207d', 'Selimut Tetangga', 'Repvblik', 'Dunia Tanpa Luka', 225,
        'selimut-tetangga.mp3', 'selimut-tetangga.low.mp3', 'selimut-tetangga.jpg',
        $lrc$[00:16.59] Bersabarlah sayang, aku akan pulang
[00:23.74] Jangan dengarkan gosip murahan tentang aku
[00:30.73] Berjanjilah sayang, 'tuk s'lalu setia
[00:37.48] Meski ku tak s'lalu di sampingmu
[00:43.87] Tak usah menangis, meratapi aku
[00:51.02] Tak perlu kau berfikir ku meninggalkanmu
[01:00.07] Mana mungkin selimut tetangga
[01:06.93] Hangati tubuhku dalam kedinginan
[01:14.17] Malam-malam panjang, setiap tidurku
[01:20.90] S'lalu kesepian
[01:28.38] Mana mungkin selimut tetangga
[01:34.64] Hangati tubuhku dalam kedinginan
[01:41.86] Malam-malam panjang, setiap tidurku
[01:49.06] S'lalu kesepian
[01:58.61] Berjanjilah sayang, 'tuk s'lalu setia
[02:05.40] Meski ku tak s'lalu di sampingmu
[02:12.23] Tak usah menangis, meratapi aku
[02:19.13] Tak perlu kau berfikir ku meninggalkanmu
[02:24.38] Wo-wo-oh, come on
[02:29.47] 
[02:40.73] (Are you ready?)
[02:42.03] Mana mungkin selimut tetangga
[02:48.65] Hangati tubuhku dalam kedinginan
[02:55.64] Malam-malam panjang, setiap tidurku
[03:02.69] S'lalu kesepian, huo-oh
[03:10.09] Mana mungkin selimut tetangga
[03:16.79] Hangati tubuhku dalam kedinginan
[03:24.26] Malam-malam panjang, setiap tidurku
[03:31.27] S'lalu kesepian, huo-ooh
[03:38.13] Mana mungkin selimut tetangga
[03:45.64] Hangati tubuhku dalam kedinginan
[03:52.95] Malam-malam panjang, setiap tidurku
[03:59.72] S'lalu kesepian, huo-oh
[04:06.97] Mana mungkin selimut tetangga
[04:14.28] Hangati tubuhku dalam kedinginan
[04:20.90] Malam-malam panjang, setiap tidurku
[04:28.34] S'lalu kesepian
[04:38.30] Bersabarlah sayang, aku akan pulang
[04:49.68] Asyik, mantap, repvblikku terbaik
[04:56.16]$lrc$,
        '{}', 4847556, '268f8aba965ee429e588e0618167613c2ac0c35b8a9fb902adad88f000f79ee1', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('ecfe5427-88f7-569e-bb82-e575be68d657', 'Dia Milikku', 'Yovie & Nuno', 'The Special One', 212,
        'dia-milikku.mp3', 'dia-milikku.low.mp3', 'dia-milikku.jpg',
        $lrc$[00:16.04] Semula ku tak tahu
[00:19.97] Engkau juga 'kan ingin memilikinya
[00:27.76] Bukankah ku lebih dulu
[00:30.99] Bila engkau temanku
[00:33.83] Sebaiknya tak mengganggu
[00:38.37] Dia untukku, bukan untukmu
[00:41.17] Dia milikku, bukan milikmu
[00:44.36] Pergilah kamu, jangan kauganggu
[00:47.26] Biarkan aku mendekatinya
[00:50.61] Kamu tak akan mungkin mendapatkannya
[00:54.68] Karena dia berikan aku pertanda cinta
[00:59.23] Janganlah kamu banyak bermimpi
[01:06.21] Dia untuk aku
[01:10.08] Bukankah belum pasti
[01:14.06] Kamu juga 'kan jadi dengan dirinya
[01:21.93] Dia yang menentukan
[01:25.00] Apa yang 'kan terjadi
[01:27.85] Tak usah mengaturku
[01:32.31] Dia untukku, bukan untukmu
[01:35.27] Dia milikku, bukan milikmu
[01:38.31] Lihatlah nanti, lihatlah saja
[01:41.16] Biarkan aku mendekatinya
[01:44.88] Kamu tak akan mungkin mendapatkannya
[01:48.79] Karena dia berikan aku pertanda juga
[01:53.37] Janganlah kamu banyak bermimpi
[01:56.81] 
[02:09.21] Kusarankan engkau mundur saja
[02:18.74] Dia untukku, bukan untukmu
[02:21.82] Dia milikku, bukan milikmu
[02:24.61] Pergilah kamu, jangan kauganggu
[02:27.78] Biarkan aku mendekatinya
[02:31.11] Kamu tak akan mungkin mendapatkannya
[02:35.16] Karena dia berikan aku pertanda juga
[02:39.76] Janganlah kamu banyak bermimpi
[02:42.76] Dia untukku, dia untukku
[02:45.66] Dia milikku, dia milikku
[02:48.79] Lihatlah nanti, lihatlah saja
[02:51.83] Biarkan aku mendekatinya
[02:55.23] Kamu tak akan mungkin mendapatkannya
[02:59.14] Karena dia berikan aku pertanda juga
[03:03.69] Janganlah kamu banyak bermimpi
[03:10.54] Dia untuk aku
[03:14.61] Bukan, dia untuk aku
[03:21.92]$lrc$,
        '{}', 4636962, '165a2281ceec4673c47a35a97481516ef52e63942c7bc96c9aea8b7b21d7e083', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('00eb9bdf-243b-5615-ae7b-8d8f43177d5a', 'Janji Suci', 'Yovie & Nuno', 'The Special One', 199,
        'janji-suci.mp3', 'janji-suci.low.mp3', 'janji-suci.jpg',
        $lrc$[00:12.10] Dengarkanlah, wanita pujaanku
[00:19.48] Malam ini akan kusampaikan
[00:26.58] Hasrat suci kepadamu, dewiku
[00:33.75] Dengarkanlah kesungguhan ini
[00:39.54] Aku ingin mempersuntingmu
[00:46.89] 'Tuk yang pertama dan terakhir
[00:54.04] Jangan kau tolak dan buatku hancur
[00:57.81] Ku tak akan mengulang 'tuk meminta
[01:01.49] Satu keyakinan hatiku ini
[01:05.05] Akulah yang terbaik untukmu
[01:09.80] 
[01:12.12] Dengarkanlah, wanita impianku
[01:19.42] Malam ini akan kusampaikan
[01:26.74] Janji suci, satu untuk selamanya
[01:34.08] Dengarkanlah kesungguhan ini
[01:39.94] Aku ingin mempersuntingmu
[01:47.18] 'Tuk yang pertama dan terakhir
[01:54.44] Jangan kau tolak dan buatku hancur
[01:58.34] Ku tak akan mengulang 'tuk meminta
[02:01.89] Satu keyakinan hatiku ini
[02:05.69] Akulah yang terbaik untukmu
[02:11.03] 
[02:25.55] Jangan kau tolak dan buatku hancur
[02:29.14] Ku tak akan mengulang 'tuk meminta
[02:32.61] Satu keyakinan hatiku ini
[02:36.33] Akulah yang terbaik untukmu
[02:40.16] Jangan kau tolak dan buatku hancur
[02:43.65] Ku tak akan mengulang 'tuk meminta
[02:47.35] Satu keyakinan hatiku ini
[02:50.10] Akulah yang terbaik untukmu
[02:56.56] Akulah yang terbaik untukmu
[03:01.30] Oh-oh-oh, oh-oh
[03:08.06]$lrc$,
        '{}', 4114451, 'cd9f5e4bee904562f7ebc7431d4dc7eb86f0c57f50ac271dbb4cd352e3eb9a50', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('2843e0a2-b5c1-517e-a147-1f23a68336ab', 'Menjaga Hati', 'Yovie & Nuno', 'The Special One', 238,
        'menjaga-hati.mp3', 'menjaga-hati.low.mp3', 'menjaga-hati.jpg',
        $lrc$[00:15.82] Masih tertinggal bayanganmu
[00:22.50] Yang telah membekas di relung hatiku
[00:26.39] 
[00:29.33] Hujan tanpa henti seolah pertanda
[00:36.35] Cinta tak di sini lagi, kau t'lah berpaling
[00:45.60] Biarkan aku menjaga perasaan ini, oh
[00:52.32] Menjaga segenap cinta yang telah kau beri
[00:59.12] Engkau pergi, aku takkan pergi
[01:02.55] Kau menjauh, aku takkan jauh
[01:05.82] Sebenarnya diriku masih mengharapkanmu, oh, oh-oh
[01:16.86] Masih adakah cahaya rindumu
[01:23.70] Yang dulu selalu cerminkan hatimu?
[01:30.49] Aku takkan bisa menghapus dirimu
[01:37.25] Meski kulihat kini kau di seberang sana
[01:44.88] Biarkan aku menjaga perasaan ini, oh
[01:51.49] Menjaga segenap cinta yang telah kau beri
[01:58.25] Engkau pergi, aku takkan pergi
[02:01.64] Kau menjauh, aku takkan jauh
[02:04.94] Sebenarnya diriku masih mengharapkanmu
[02:12.65] Andai akhirnya
[02:15.95] Kau tak juga kembali
[02:19.38] Aku tetap sendiri
[02:22.64] Menjaga hati
[02:27.50] 
[02:30.31] (Biarkan aku menjaga perasaan ini, oh)
[02:37.27] (Menjaga segenap cinta yang telah kau beri)
[02:43.02] Oh, engkau pergi, aku takkan pergi
[02:47.32] Kau menjauh, aku takkan jauh
[02:50.44] Sebenarnya diriku masih mengharapkanmu
[02:57.46] Biarkan aku menjaga perasaan ini, oh
[03:04.27] Menjaga segenap cinta yang telah kau beri
[03:10.99] Engkau pergi, aku takkan pergi
[03:14.38] Kau menjauh, aku takkan jauh
[03:17.62] Sebenarnya diriku masih mengharapkanmu
[03:22.22] 
[03:24.32] Sejujurnya diriku masih mengharapkanmu
[03:32.38] Ho-oh
[03:35.98] Ho-oh-oh
[03:39.40] Ho-oh
[03:40.21]$lrc$,
        '{}', 4893473, '928b496ae07447c03abfc54fa3c356399f8af75fd83e61dfc08aec09421f0005', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('e45be2ac-b886-5a4c-ba7b-fccca908379a', 'Rindu Setengah Mati', 'D''Masiv', 'Menuju Nirwana', 213,
        'rindu-setengah-mati.mp3', 'rindu-setengah-mati.low.mp3', 'rindu-setengah-mati.jpg',
        $lrc$[00:14.09] Aku ingin engkau ada di sini
[00:19.33] Menemani ku saat sepi
[00:26.44] Menemani ku saat gundah
[00:37.38] Berat hidup ini tanpa dirimu
[00:48.66] Ku hanya mencintai kamu
[00:57.64] Ku hanya memiliki kamu, ohh
[01:06.00] Aku rindu setengah mati kepadamu
[01:18.09] Sungguh ku ingin kau tahu
[01:23.02] Aku rindu setengah mati
[01:35.48] Meski tak lama kita tak bertemu
[01:47.35] Ku selalu memimpikan kamu
[01:55.33] Ku tak bisa hidup tanpamu, ohh
[02:04.72] Aku rindu setengah mati kepadamu
[02:16.22] Sungguh ku ingin kau tau
[02:21.90] Aku rindu setengah mati
[02:34.47] Aku rindu (aku rindu)
[03:01.65] Aku rindu (aku rindu)
[03:03.05] Aku rindu setengah mati kepadamu (kurang keras suaranya)
[03:04.51] Sungguh ku ingin kau tau
[03:15.65] Aku rindu setengah mati, ohh
[03:17.01] Aku rindu setengah mati kepadamu
[03:18.09] Sungguh ku ingin kau tau
[03:19.16] Aku rindu setengah mati
[03:20.29] Aku rindu setengah mati kepadamu
[03:22.04] Sungguh ku ingin kau tau
[03:23.49] Aku rindu setengah mati
[03:24.72] Aku rindu (aku rindu)
[03:26.95]$lrc$,
        '{}', 4958925, '0b5673133ece90582e4c9d67e6e36278382b1839b9991a6034a15b66dc4b3588', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('eb6391ad-c436-52b1-aca2-46a5cf64353f', 'Jangan Menyerah', 'D''Masiv', 'Perubahan', 260,
        'jangan-menyerah.mp3', 'jangan-menyerah.low.mp3', 'jangan-menyerah.jpg',
        $lrc$[00:20.20] Tak ada manusia
[00:24.31] Yang terlahir sempurna
[00:30.32] Jangan kau sesali
[00:34.22] S'gala yang telah terjadi
[00:40.10] Kita pasti pernah
[00:43.99] Dapatkan cobaan yang berat
[00:49.76] Seakan hidup ini
[00:54.06] Tak ada artinya lagi
[00:58.94] Syukuri apa yang ada
[01:03.91] Hidup adalah anug'rah
[01:08.57] Tetap jalani hidup ini
[01:13.81] Melakukan yang terbaik
[01:21.02] 
[01:29.52] Tak ada manusia
[01:33.64] Yang terlahir sempurna
[01:39.54] Jangan kau sesali
[01:43.41] S'gala yang telah terjadi
[01:48.45] Syukuri apa yang ada
[01:53.38] Hidup adalah anug'rah
[01:58.03] Tetap jalani hidup ini
[02:03.36] Melakukan yang terbaik
[02:08.05] Tuhan pasti 'kan menunjukkan
[02:12.99] Kebesaran dan kuasa-Nya
[02:17.82] Bagi hamba-Nya yang sabar
[02:23.06] Dan tak kenal putus asa
[02:30.02] 
[02:43.07] (Syukuri apa yang ada)
[02:47.55] Jangan menyerah
[02:49.16] Jangan menyerah
[02:52.40] Jangan menyerah
[02:57.37] Jangan menyerah
[02:59.83] Jangan menyerah
[03:02.30] Jangan menyerah, oh-oh
[03:07.67] Syukuri apa yang ada
[03:12.65] Hidup adalah anug'rah
[03:17.22] Tetap jalani hidup ini
[03:22.40] Melakukan yang terbaik
[03:27.25] Tuhan pasti 'kan menunjukkan
[03:32.01] Kebesaran dan kuasa-Nya
[03:36.97] Bagi hamba-Nya yang sabar
[03:42.21] Dan tak kenal putus asa
[03:47.16] Dan tak kenal putus asa
[03:52.01]$lrc$,
        '{}', 6387048, 'f0e2a2e22fb3633b176a203e2d5143c9a063a2cb036b72f3d15733ab48aeac26', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('23ec18ae-14f9-56ba-8b11-5ac0094a1426', 'Laskar Pelangi', 'Nidji', 'Laskar Pelangi', 229,
        'laskar-pelangi.mp3', 'laskar-pelangi.low.mp3', 'laskar-pelangi.jpg',
        $lrc$[00:12.47] Mimpi adalah kunci
[00:17.27] Untuk kita menaklukkan dunia
[00:23.05] Berlarilah tanpa lelah
[00:28.36] Sampai engkau meraihnya
[00:34.07] Laskar pelangi
[00:38.65] Takkan terikat waktu
[00:44.36] Bebaskan mimpimu di angkasa
[00:49.52] Warnai bintang di jiwa
[00:57.59] Menarilah dan terus tertawa
[01:02.63] Walau dunia tak seindah surga
[01:08.15] Bersyukurlah pada Yang Kuasa
[01:13.34] Cinta kita di dunia
[01:20.28] Selamanya
[01:24.19] 
[01:32.63] Cinta kepada hidup
[01:37.32] Memberikan senyuman abadi
[01:43.34] Walau hidup kadang tak adil
[01:48.20] Tapi cinta lengkapi kita
[01:55.58] Ho-oh-oh
[02:02.07] Oh-oh, o, o, ho-oh
[02:07.42] Laskar pelangi
[02:11.94] Takkan terikat waktu
[02:17.32] Jangan berhenti mewarnai
[02:23.12] Jutaan mimpi di bumi, oh
[02:31.69] Menarilah dan terus tertawa
[02:36.62] Walau dunia tak seindah surga
[02:42.03] Bersyukurlah pada Yang Kuasa
[02:47.57] Cinta kita di dunia, ho-oh
[02:55.15] Menarilah dan terus tertawa
[03:00.62] Walau dunia tak seindah surga
[03:06.22] Bersyukurlah pada Yang Kuasa
[03:11.48] Cinta kita di dunia
[03:17.89] Selamanya
[03:23.30] Selamanya
[03:29.73] Laskar pelangi
[03:34.76] Takkan terikat waktu, uh, oh
[03:41.05]$lrc$,
        '{}', 5576504, 'eb9cf379cfd8f92780aa698c0626e886f47572684bea095291b37c1c740fc3d8', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('58692578-bb34-53f9-b2f1-bc16b6cfdc9f', 'Ku Takkan Bisa', 'Nidji', 'Breakthru''', 226,
        'ku-takkan-bisa.mp3', 'ku-takkan-bisa.low.mp3', 'ku-takkan-bisa.jpg',
        $lrc$[00:17.78] Memang kau yang takkan bisa
[00:21.17] Memeluk diriku seterusnya
[00:24.85] Harus kusadari itu
[00:28.80] Harus kusadari itu
[00:31.63] Memang tak bahagia dirimu
[00:36.65] Saat kau tak ada di sisiku
[00:40.06] Harus kusadari itu
[00:43.99] Harus kusadari itu
[00:48.48] Kau takkan bisa
[00:52.90] Buatku menjauh
[00:56.99] Dan kau hancurkan aku
[01:00.16] Jika kau pergi dariku
[01:02.74] Membuang hidupku
[01:04.89] 'Ku tak akan bisa
[01:08.79] 'Ku tak akan bisa
[01:11.94] Menjauh darimu
[01:14.50] Sepanjang hidupku
[01:16.76] O-O-O-OH OO-OO-OO-OOO
[01:20.60] 'Ku tak akan bisa
[01:24.17] 'Ku tak akan bisa
[01:27.79] Melihat dirimu bersama dirinya
[01:32.94] O-O-O-OH OO-OO-OO-OOO
[01:39.30] Kau kudambakan
[01:43.41] Tapi tak mungkin kudapatkan
[01:46.89] Harus kusadari itu
[01:50.01] Harus kusadari itu
[01:53.40] 
[01:56.02] Kau takkan bisa
[01:59.80] Buatku menjauh
[02:03.93] Dan kau hancurkan aku
[02:07.45] Jika kau pergi dariku
[02:09.90] Membuang hidupku
[02:12.02] 'Ku tak akan bisa
[02:15.43] 'Ku tak akan bisa
[02:19.25] Menjauh darimu
[02:21.43] Sepanjang hidupku
[02:23.86] O-O-O-OH OO-OO-OO-OOO
[02:27.50] 'Ku tak akan bisa
[02:31.29] Dan ow-ow-ow-ow-ow
[02:34.66] 'Ku takkan bisa
[02:37.38] Melihat dirimu bersama dirinya
[02:42.22] 
[02:59.19] 'Ku tak akan bisa
[03:02.65] 'Ku tak akan bisa
[03:06.44] Menjauh darimu
[03:08.54] Sepanjang hidupku
[03:10.54] Oooo. oo oo oo ooo.
[03:15.04] Ku tak akan bisa
[03:18.28] Dan aku tak akan bisa
[03:21.84] Melihat dirimu bersama dirinya
[03:25.02]$lrc$,
        '{}', 5439262, 'af43ca68e6fd1c0196cc47e4ccf61dbf79768f316035163bb596a1fa69b8628e', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('c08c1da6-7290-5134-af14-7f16754a01b8', 'Cinta dan Benci', 'Geisha', 'Meraih Bintang', 251,
        'cinta-dan-benci.mp3', 'cinta-dan-benci.low.mp3', 'cinta-dan-benci.jpg',
        $lrc$[00:11.06] Bagaimana cara membuatmu bahagia?
[00:18.01] Nyaris ku menyerah jalani semua
[00:25.04] T'lah berbagai kata kuungkap percuma
[00:32.23] Agar kau percaya cintaku berharga
[00:37.87] Tak kuat ku menahanmu
[00:41.51] Mempertahankan cintaku
[00:44.95] Namun, kau begitu saja
[00:48.78] Tak pernah merindu
[00:53.93] Sungguh, aku tak bisa
[00:57.49] Sampai kapan pun tak bisa
[01:01.25] Membenci dirimu
[01:04.06] Sesungguhnya, aku tak mampu
[01:08.31] Sulit untuk ku bisa
[01:11.58] Sangat sulit, ku tak bisa
[01:15.57] Memisahkan s'gala
[01:18.49] Cinta dan benci yang kurasa, oh
[01:29.51] Apa kau mengerti ku sedih sendiri?
[01:36.80] Tanpa ada kamu, ku merasa sepi
[01:42.32] T'lah lama ku menantimu
[01:46.09] Diam sendiri menunggu
[01:49.46] Setengah hati mencinta
[01:53.02] Ku sakit kar'namu
[01:58.43] Sungguh, aku tak bisa
[02:01.85] Sampai kapan pun tak bisa
[02:05.70] Membenci dirimu
[02:08.51] Sesungguhnya, aku tak mampu
[02:12.84] Sulit untuk ku bisa
[02:16.00] Sangat sulit, ku tak bisa
[02:20.04] Memisahkan s'gala
[02:22.82] Cinta dan benci yang kurasa
[02:30.47] Ho-ho-uh
[02:43.91] Hu-uh-uh-uh
[02:51.63] Uh-wo-oh-ho, ku sakit kar'namu, oh
[02:59.22] Sulit untuk ku bisa
[03:02.83] Sangat sulit, ku tak bisa
[03:06.71] Memisahkan s'gala
[03:09.34] Cinta dan benci, oh
[03:13.78] Sungguh, aku tak bisa (sungguh, aku tak bisa)
[03:20.90] Membenci dirimu
[03:23.88] Sesungguhnya, aku tak mampu
[03:28.18] Sungguh, aku tak bisa
[03:31.35] Sampai kapan pun tak bisa
[03:35.24] Memisahkan s'gala
[03:38.09] Cinta dan benci, ho-oh
[03:45.24] Cinta dan benci, ho-oh
[03:52.21] Yang kurasa
[03:57.59]$lrc$,
        '{}', 5645553, '572ee6e941dcfa318667cc6857245c82ec2fd73b6551027478d33ce772a0984c', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('2e75b18f-67b7-5a35-8421-cfd9ea40b1b6', 'Kamu Yang Pertama', 'Geisha', 'Meraih Bintang', 183,
        'kamu-yang-pertama.mp3', 'kamu-yang-pertama.low.mp3', 'kamu-yang-pertama.jpg',
        $lrc$[00:21.01] Berawal dari cintaku pertama
[00:24.66] Di awal ku jumpa
[00:28.18] Kamu benar membuatku tergila-gila
[00:31.86] Ke langit jadinya
[00:35.29] Kau pun kirimkan s'ribu puisi cinta
[00:38.87] Tak pernah kuduga
[00:42.45] Kubalas kamu dengan senyuman manja
[00:45.98] Kau hanya tertawa
[00:49.34] Malu-malu, tapi mau
[00:51.52] Kulihat, sayang, tampak jelas di matamu
[00:56.42] Lama-lama kau mendekat
[00:58.68] Kulihat, sayang, katakan cinta untukku
[01:02.67] Kamu memang yang pertama, cinta
[01:06.45] Menyentuh pipiku dengan manja
[01:09.96] Kar'na kamu yang kurasa, cinta
[01:14.15] Mendapatkan s'galanya
[01:17.94] Kau mulai lagi dengan tingkah lakumu
[01:21.40] Ku tersipu malu
[01:24.96] Kau titip salam lewat teman baikku
[01:28.61] Berdegup jantungku
[01:32.07] Malu-malu, tapi mau
[01:34.13] Kulihat, sayang, tampak jelas di matamu
[01:39.29] Lama-lama kau mendekat
[01:41.21] Kulihat, sayang, katakan cinta untukku
[01:45.44] Kamu memang yang pertama, cinta
[01:49.12] Memulai dengan senyuman manja
[01:52.61] Kar'na kamu yang kurasa, cinta
[01:56.76] Lebih dari s'galanya, cinta
[02:04.51] 
[02:11.16] Ho-oh, kamu memang yang pertama, cinta
[02:17.46] Menyentuh pipiku dengan manja
[02:21.11] Kar'na kamu yang kurasa, cinta
[02:25.17] Mendapatkan s'galanya
[02:28.12] Kamu memang yang pertama, cinta
[02:31.89] Memulai dengan senyuman manja
[02:35.23] Kar'na kamu yang kurasa, cinta
[02:39.52] Lebih dari s'galanya, cinta
[02:50.47] Cinta
[02:58.29]$lrc$,
        '{}', 4383342, '43917f3da93f36f73148eb6d5434123f82e33c8be6900aee5770c24c9f453567', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('7e334b82-ee72-5dc1-89c6-10f6906ea904', 'Pelan-Pelan Saja', 'Kotak', 'Kotak Kedua', 240,
        'pelan-pelan-saja.mp3', 'pelan-pelan-saja.low.mp3', 'pelan-pelan-saja.jpg',
        $lrc$[00:13.24] Ku tahu, kamu pasti rasa
[00:18.71] Apa yang kurasa
[00:25.85] Ku tahu, cepat atau lambat
[00:31.38] Kamu 'kan mengerti
[00:38.53] Hati bila dipaksakan
[00:44.06] Pasti takkan baik
[00:51.25] Pantasnya kamu mencintai
[00:56.49] Yang juga cintai dirimu
[01:03.13] 
[01:05.33] Cinta kamu
[01:09.72] 
[01:12.16] Lepaskanlah ikatanmu dengan aku
[01:21.68] Biar kamu senang
[01:24.75] Bila berat melupakan aku
[01:32.26] Pelan-pelan saja
[01:37.47] 
[01:41.60] Tak ada niat menyakiti
[01:47.27] Inilah hatiku
[01:54.43] Pantasnya kamu mencintai
[01:59.60] Yang juga cintai dirimu
[02:06.29] 
[02:08.57] Cinta kamu
[02:12.16] Lepaskanlah ikatanmu dengan aku
[02:21.63] Biar kamu senang
[02:24.91] Bila berat melupakan aku
[02:32.15] Pelan-pelan saja, oh
[02:41.58] 
[02:54.31] Pelan-pelan saja
[02:59.57] Lepaskanlah ikatanmu dengan aku
[03:09.02] Biar kamu senang
[03:12.06] Bila berat melupakan aku
[03:20.30] 
[03:24.29] Pelan-pelan saja
[03:30.79] Pelan-pelan saja
[03:35.07] (Lepaskan aku, lepaskan aku, lepaskan aku)
[03:43.31] Pelan-pelan saja
[03:46.94]$lrc$,
        '{}', 5576678, 'e0cd9b33482a749ac3c238eccd695b2649310eec8973b756ab4e8cf3d2c5c562', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('b0485864-c20c-5087-9272-e61a2b7a1e2d', 'Asmara', 'Setia Band', 'Asmara', 262,
        'asmara.mp3', 'asmara.low.mp3', 'asmara.jpg',
        $lrc$[00:10.98] Bila tak ada lagi cintamu
[00:16.13] Yang indah untukku
[00:20.16] Harusnya kau tahu betapa hidupku
[00:25.90] Sepi tak sempurna
[00:29.87] Bila tak ada lagi sayangmu
[00:35.29] Yang tulus untukku
[00:39.02] Harusnya kau tahu (kau tahu) betapa hidupku
[00:44.77] Sakit dan ku terluka
[00:48.40] Hingga aku terjatuh, tersiksa batinku
[00:54.35] Sudah tak sempurna
[00:57.94] Rusaklah harapanku dan lalu kau pergi
[01:03.55] Kini terbang jauh hilang
[01:07.77] Asmara, ini telah menyakitkanku
[01:15.67] Cinta menusuk jantungku
[01:20.34] Dan merusak hidupku, oo-oo-oh
[01:26.78] Asmara, kurang apa ku padamu
[01:34.57] Sampai kau tak kenal aku
[01:40.28] Hingga ku terluka (haa-aa)
[01:47.66] 
[02:00.74] Hu-woo-oo-oh-yeah-yeah-yeah
[02:22.67] 
[02:26.83] Uu-uu
[02:30.18] Hingga aku terjatuh, tersiksa batinku
[02:35.86] Sudah tak sempurna
[02:39.52] Rusaklah harapanku dan lalu kau pergi
[02:45.07] Kini terbang jauh hilang
[02:49.22] Asmara, ini telah menyakitkanku
[02:57.26] Cinta menusuk jantungku
[03:02.00] Dan merusak hidupku, oo-oo-oh
[03:08.17] Asmara, kurang apa ku padamu
[03:15.93] Sampai kau tak kenal aku
[03:21.76] Hingga ku terluka
[03:27.36] Asmara (haa-aa), ini telah menyakitkanku (haa-aa)
[03:35.01] Cinta menusuk jantungku
[03:39.89] Dan merusak hidupku, hu-woo-uu
[03:46.03] Asmara (asmara), kurang apa ku padamu (haa-aa)
[03:53.62] Sampai kau tak kenal aku
[03:59.07] Oh, hingga kuterluka (haa-aa)
[04:06.42] Uh
[04:07.33]$lrc$,
        '{}', 5603742, '5dae13fef77f820fcd4e8d39f931642089fc45a91f72ed13dc4559c7ea99bf20', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('0ea9703a-a53d-5cf3-9d11-32e3d74cfbd0', 'Dik', 'Wali', 'Orang Bilang', 274,
        'dik.mp3', 'dik.low.mp3', 'dik.jpg',
        $lrc$[00:10.51] Dik, aku pinta kau akan selalu setia
[00:25.98] Dik, aku mohon kau selalu menemani
[00:40.95] Saat 'ku tengah terluka
[00:46.41] Kala 'ku tengah gundah
[00:53.83] 'Ku akan menjagamu di bangun dan tidurmu
[01:01.51] Di semua mimpi dan nyatamu
[01:08.77] 'Ku akan menjagamu 'tuk hidup dan matiku
[01:16.30] 'Tak ingin, tak 'ingin kau rapuh
[01:24.39] Dik, jangan engkau pergi tinggalkan aku, oh
[01:39.99] Dik, ingin aku cinta dan cinta selalu
[01:52.82] Saat kau tengah terluka
[02:00.53] Kala kau tengah gundah
[02:07.48] 'Ku akan menjagamu di bangun dan tidurmu
[02:15.16] Di semua mimpi dan nyatamu
[02:22.44] 'Ku akan menjagamu 'tuk hidup dan matiku
[02:29.80] 'Tak ingin, 'tak ingin kau rapuh
[02:40.10] 
[02:55.69] (Kau akan menjagaku di bangun dan tidurku)
[03:03.22] (Di semua mimpi dan nyataku)
[03:15.58] (Kau akan menjagaku 'tuk hidup dan matiku)
[03:18.55] ('Tak ingin, 'tak ingin kau rapuh)
[03:24.92] 'Ku akan menjagamu di bangun dan tidurmu
[03:32.21] Di semua mimpi dan nyatamu, oh
[03:39.72] 'Ku akan menjagamu 'tuk hidup dan matiku
[03:47.19] 'Tak ingin, 'tak ingin kau rapuh
[03:56.03]$lrc$,
        '{}', 6037935, '32c064801f9046870b69250929861dca756afdbdb716ea079d435a446a60cd6a', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('a2c1b2ef-70fd-56fd-b4de-6cb4dc0b82b0', 'Baik-Baik Sayang', 'Wali', 'Orang Bilang', 251,
        'baik-baik-sayang.mp3', 'baik-baik-sayang.low.mp3', 'baik-baik-sayang.jpg',
        $lrc$[00:16.06] Aku tak ingin kau menangis bersedih
[00:23.66] Sudahi air mata darimu
[00:31.39] Yang aku ingin, arti hadir diriku
[00:38.72] 'Kan menghapus dukamu, sayang
[00:45.98] Kar'na bagiku, kau kehormatanku
[00:53.98] Dengarkan, dengarkan aku
[01:01.39] 
[01:05.07] Hanya satu pintaku, untukmu dan hidupmu
[01:13.44] Baik-baik, sayang, ada aku untukmu
[01:21.03] Hanya satu pintaku, di siang dan malammu
[01:28.84] Baik-baik, sayang, kar'na aku untukmu
[01:38.67] Semua keinginan akan aku lakukan
[01:46.25] Sekuat, semampuku, sayang
[01:53.09] Kar'na bagiku kau kehormatanku
[02:01.18] Dengarkan, dengarkan aku
[02:08.63] Hanya satu pintaku, untukmu dan hidupmu
[02:16.86] Baik-baik, sayang, ada aku untukmu
[02:24.41] Hanya satu pintaku, di siang dan malammu
[02:32.47] Baik-baik, sayang, kar'na aku untukmu
[02:40.77] 
[02:59.08] (Hanya satu pintaku, untukmu dan hidupmu)
[03:06.81] (Baik-baik, sayang, ada aku untukmu)
[03:14.27] (Hanya satu pintaku, di siang dan malammu)
[03:22.20] (Baik-baik, sayang, kar'na aku untukmu)
[03:30.35] Hanya satu pintaku, untukmu dan hidupmu
[03:39.54] Baik-baik, sayang, ada aku untukmu
[03:46.55] Hanya satu pintaku, di siang dan malammu
[03:54.87] Baik-baik, sayang, kar'na aku untukmu
[04:00.75]$lrc$,
        '{}', 6109510, '7c17e769b23323e2905c76910b0639aac8154b36c48f0951a9e026f8aaaf8cf7', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('89b397ce-3d18-57d9-b1d2-f04f0e264c8a', 'Tulus', 'Radja', 'Langkah Baru', 263,
        'tulus.mp3', 'tulus.low.mp3', 'tulus.jpg',
        $lrc$[00:38.95] Kekasih aku tak mengerti
[00:44.95] Apa yang ada di dalam hatimu
[00:50.99] Kau diam kau tersenyum padaku
[00:56.64] Di saat ku salah
[01:04.49] Jangan pernah dustai hati
[01:11.10] Bila memang sudah tak cinta lagi
[01:17.29] Percuma bila terus bersama
[01:22.72] Pastikan terpisah
[01:29.16] Tuluskah hatimu mencintai aku
[01:35.63] Bila aku pernah menyakiti hatimu
[01:42.14] Maafkan aku lupakanlah aku
[01:48.20] Bila itu maumu
[01:51.89] Tuluskah hatimu mencintai aku
[01:58.59] Bila aku pernah melakukan salah
[02:04.89] Maafkan aku lupakanlah aku
[02:11.10] Namun jangan tinggalkan cintaku
[02:29.70] Jangan pernah dustai hati
[02:35.96] Bila memang sudah tak cinta lagi
[02:42.12] Percuma bila terus bersama
[02:47.50] Pastikan terpisah
[03:13.95] Tuluskah hatimu mencintai aku
[03:20.00] Bila aku pernah menyakiti hatimu
[03:26.54] Maafkan aku lupakanlah aku
[03:32.60] Bila itu maumu
[03:36.22] Tuluskah hatimu mencintai aku
[03:42.84] Bila aku pernah melakukan salah
[03:49.33] Maafkan aku lupakanlah aku
[03:55.48] Namun jangan tinggalkan cintaku oh oh$lrc$,
        '{}', 5787922, 'd325aba526c3ad8f3efd73d49661d696a42651061f31969819130bd5cf763686', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('73ad7828-dbb5-5dd4-ae6f-2f74316ad89e', 'Ku Tak Bisa', 'Slank', 'Tujuh', 263,
        'ku-tak-bisa.mp3', 'ku-tak-bisa.low.mp3', 'ku-tak-bisa.jpg',
        $lrc$[00:04.61] Pernah berpikir tuk pergi
[00:07.48] 
[00:11.83] Dan terlintas tinggalkan kau sendiri
[00:16.65] 
[00:18.92] Sempat ingin sudahi sampai di sini
[00:25.61] Coba lari dari kenyataan, tapi
[00:29.68] Ku tak bisa
[00:33.20] Jauh
[00:36.95] Jauh
[00:39.55] Darimu
[00:42.95] Ku tak bisa
[00:46.96] Jauh
[00:50.48] Jauh
[00:53.02] Darimu
[00:56.78] 
[01:03.03] Lalu mau apa lagi?
[01:09.53] Kalau kita sudah nggak saling mengerti
[01:16.08] Sampai kapan bertahan seperti ini?
[01:22.53] Dua hati bercampur emosi, tapi
[01:27.50] Ku tak bisa
[01:31.42] Jauh
[01:34.63] Jauh
[01:37.29] Darimu
[01:41.17] Ku tak bisa
[01:45.06] Jauh
[01:48.29] Jauh
[01:51.03] Darimu
[01:55.28] 
[02:20.57] Sabar-sabar, aku coba sabar
[02:27.06] Sadars-sadar, seharusnya kita sadar
[02:32.55] Kau dan aku tercipta
[02:36.64] Nggak boleh terpisah
[02:42.47] 
[02:44.65] Dan tak bisa
[02:48.55] Jauh
[02:52.11] Jauh
[02:54.57] Darimu
[02:58.27] Ku tak bisa
[03:02.22] Jauh
[03:06.08] Jauh
[03:08.56] Darimu
[03:12.34] 
[03:15.62] Ku tak bisa
[03:19.94] Jauh
[03:23.42] Jauh
[03:26.07] Darimu
[03:29.79] Ku tak bisa
[03:33.39] Jauh
[03:36.99] Jauh
[03:39.22] Darimu
[03:43.53] Tak bisa
[03:47.09] Jauh
[03:50.05] Jauh
[03:53.05] Darimu
[03:56.89] 
[03:59.20] Oh... Oh
[04:01.69]$lrc$,
        '{}', 6310044, 'b9c52e18e13f32158ef2bf5e795157aae2a21d5f0f397b1cc5b5fa474d96b3ea', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('5eaa733d-5d65-576d-bd98-d98b2225e599', 'Terlalu Manis', 'Slank', 'Kampungan', 303,
        'terlalu-manis.mp3', 'terlalu-manis.low.mp3', 'terlalu-manis.jpg',
        $lrc$[00:07.26] Ayo Semarang, semua bernyanyi!
[00:10.23] 
[00:28.84] Kuambil gitar dan mulai memainkan
[00:35.16] Lagu lama yang biasa kita nyanyikan
[00:42.32] Tapi tak sepatah kata yang bisa terucap
[00:47.95] Hanya ingatan yang ada di kepala
[00:53.54] 
[01:10.25] Hari berganti angin tetap berhembus
[01:15.79] Cuaca berubah daun-daun tetap tumbuh
[01:24.47] Kata hatiku pun tak pernah berubah
[01:28.86] Berjalan dengan apa adanya
[01:34.74] 
[01:36.97] Di malam yang dingin dan gelap sepi
[01:44.26] Benakku melayang pada kisah kita (ayo Semarang, semua!)
[01:53.13] Terlalu manis untuk dilupakan
[01:58.81] Kenangan yang indah bersamamu tinggalah mimpi
[02:05.85] Terlalu manis untuk dilupakan
[02:12.05] Walau kita memang tak saling cinta, takkan terjadi diantara kita
[02:21.25] 
[02:30.08] Ayo, Semarang semua!
[02:32.84] 
[02:46.55] Sya-la-la, sya-la-la, sya-la-la, sya-la-la,
[02:52.90] Sya-la-la, sya-la-la, sya-la-la (Semarang, beri suaramu yang paling keras!)
[03:02.93] Di malam yang dingin dan gelap sepi
[03:09.76] 
[03:19.88] Benakku melayang pada kisah kita, yeah!
[03:29.53] Terlalu manis untuk dilupakan
[03:35.69] Kenangan yang indah bersamamu tinggalah mimpi
[03:42.95] Terlalu manis untuk dilupakan
[03:48.93] Walau kita memang tak saling cinta, takkan terjadi
[03:54.90] 
[03:57.18] Terlalu manis untuk dilupakan
[04:02.47] Kenangan yang indah di Semarang takkan kulupakan
[04:10.06] Matur nuwun, Semarang!
[04:11.09]$lrc$,
        '{}', 6116941, '2564e4c7bc7f61f7f4a0426d4bffb7d3d6d8e290216eeb13cd8411deba5f9d62', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('abc61d72-fc99-57c4-b93c-0f8b9cb69d8d', 'Kamu Harus Pulang', 'Slank', 'Virus', 301,
        'kamu-harus-pulang.mp3', 'kamu-harus-pulang.low.mp3', 'kamu-harus-pulang.jpg',
        $lrc$[00:06.36] Hmm yeah ho ho yeah yeah
[00:28.18] Pacark ayo kita pulang
[00:32.34] Waktu hampir jam dua belas malam
[00:37.51] Kita nggak bisa kemana mana lagi
[00:41.78] Karena kita sudah berjanji ho yeah
[00:56.45] Pacarku kita harus pulang
[01:00.74] Aku nggak mau nanti disalahkan
[01:05.74] Dicap jelek sama keluargamu
[01:09.84] Dimusuhi sama mamamu ho
[01:13.82] Kamu harus cepat pulang
[01:18.17] Jangan terlambat sampai dirumah
[01:22.90] Kamu harus cepat pulang
[01:27.29] Walau sedang nikmati malam ini
[01:31.72] Mereka nggak pernah mengerti
[01:36.15] Mereka nggak mau mengerti
[01:40.67] Mereka nggak akan mengerti
[01:46.86] Itu pasti
[01:57.56] Pacarku lupakan saja
[02:01.75] Rencana ke tempat hiburan malam
[02:06.83] Oh pacarku tunggu apa lagi
[02:11.19] Jangan tunggu ayam jantan berbunyi
[02:16.41] Pacarku kamu harus pulang
[02:20.45] Waktu sudah tidak memungkinkan
[02:25.62] Jangan memaksa untuk pulang pagi
[02:29.63] Itu sama saja bunuh diri
[02:33.69] Kamu harus cepat pulang
[02:38.28] Jangan terlambat sampai dirumah
[02:43.07] Kamu harus cepat pulang
[02:47.44] Walau sedang nikmati malam ini
[02:51.48] Mereka nggak pernah mengerti
[02:56.11] Mereka nggak mau mengerti
[03:00.61] Mereka nggak akan mengerti
[03:06.82] Itu pasti
[03:26.49] Aku harus cepat pulang (mendingan elo pulang deh jangan ngikutin gw terus dong)
[03:35.26] Aku harus cepat pulang wo wo yeah
[03:44.70] Kamu harus cepat pulang
[03:48.97] Jangan terlambat sampai dirumah
[03:53.47] Kamu harus cepat pulang
[03:58.02] Yeah walau sedang nikmati malam ini
[04:03.43] Kamu harus cepat pulang
[04:10.06] Jangan terlambat
[04:11.83] Kamu harus cepat pulang
[04:16.49] Walau sedang nikmati malam ini
[04:20.64] Mereka nggak pernah mengerti
[04:25.16] Mereka nggak mau mengerti
[04:29.60] Mereka nggak akan mengerti
[04:37.83] Itu pasti$lrc$,
        '{}', 7075828, 'bd34849098867dce65ff374d2a2814c29d96c899613e227132c11d9c20fd3c09', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('c66bec25-842e-535b-910b-340ce2326858', 'Bila Rasaku Ini Rasamu', 'Kerispatih', 'Kejujuran Hati', 274,
        'bila-rasaku-ini-rasamu.mp3', 'bila-rasaku-ini-rasamu.low.mp3', 'bila-rasaku-ini-rasamu.jpg',
        $lrc$[00:32.75] Aku memang terlanjur mencintaimu
[00:39.86] Dan tak pernah kusesali itu
[00:47.01] Seluruh jiwa telah kuserahkan
[00:54.35] Menggenggam janji setiaku
[01:01.35] Kumohon jangan jadikan semua ini
[01:08.53] Alasan kau menyakitiku
[01:15.48] Meskipun cintamu tak hanya untukku
[01:22.64] Tapi cobalah sejenak mengerti
[01:32.59] Bila rasaku ini rasamu
[01:42.61] 
[01:45.52] Sanggupkah engkau menahan sakitnya
[01:53.94] Terkhianati cinta yang kau jaga?
[02:00.88] Coba bayangkan kembali
[02:11.96] Betapa hancurnya hati ini, kasih
[02:22.43] Semua telah terjadi
[02:30.92] 
[03:09.13] Hu-oh-uh-oh-wo
[03:12.59] Wo-uh-wo
[03:15.95] Uh-oh, uh-uh-uh-oh
[03:19.15] Bila rasaku ini rasamu (rasamu, oh)
[03:32.27] Sanggupkah engkau menahan sakitnya
[03:40.82] Terkhianati cinta yang kau jaga?
[03:47.51] Coba bayangkan kembali
[03:58.81] Betapa hancurnya hati ini, kasih
[04:09.04] Semua telah terjadi
[04:17.93] 
[04:20.56] Aku memang terlanjur mencintaimu
[04:25.92]$lrc$,
        '{}', 6412304, '476a315da5302a6973f55b17a78785d4f81cdd34345d2f6d91eb3954b8759e4b', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('526a62c9-7459-5d81-a3bc-e900e3f86219', 'Sempurna', 'Andra & The Backbone', 'Andra & The Backbone', 267,
        'sempurna.mp3', 'sempurna.low.mp3', 'sempurna.jpg',
        $lrc$[00:09.46] Kau begitu sempurna, di mataku kau begitu indah
[00:18.65] Kau membuat diriku akan selalu memujamu
[00:29.05] Di setiap langkahku, 'ku 'kan selalu memikirkan dirimu
[00:38.29] 'Tak bisa 'ku bayangkan hidupku tanpa cintamu
[00:46.19] 
[00:48.33] Janganlah kau tinggalkan diriku
[00:52.83] Takkan mampu menghadapi semua
[00:57.83] Hanya bersamamu 'ku akan bisa
[01:02.88] Kau adalah darahku
[01:07.63] Kau adalah jantungku
[01:12.80] Kau adalah hidupku, lengkapi diriku
[01:17.83] Oh, sayangku, kau begitu sempurna
[01:29.63] Sempurna
[01:35.28] Kau genggam tanganku saat diriku lemah dan terjatuh
[01:44.48] Kau bisikkan kata dan hapus semua sesalku
[01:52.64] 
[01:54.65] Janganlah kau tinggalkan diriku
[01:59.20] Takkan mampu menghadapi semua
[02:04.03] Hanya bersamamu 'ku akan bisa
[02:08.98] Kau adalah darahku
[02:13.87] Kau adalah jantungku
[02:18.75] Kau adalah hidupku, lengkapi diriku
[02:23.94] Oh, sayangku, kau begitu sempurna
[02:35.56] Sempurna
[02:40.63] 
[02:50.85] Janganlah kau tinggalkan diriku
[02:55.41] Takkan mampu menghadapi semua
[03:00.26] Hanya bersamamu 'ku akan bisa
[03:05.27] Kau adalah darahku (darahku)
[03:10.01] Kau adalah jantungku (jantungku)
[03:15.18] Kau adalah hidupku, lengkapi diriku
[03:20.25] Oh, sayangku, kau begitu-
[03:24.91] Kau adalah darahku (darahku)
[03:29.73] Kau adalah jantungku (jantungku)
[03:34.61] Kau adalah hidupku, lengkapi diriku
[03:39.87] Oh, sayangku, kau begitu-
[03:45.10] Sayangku, kau begitu sempurna
[03:56.30] Sempurna
[04:13.29]$lrc$,
        '{}', 6214553, 'd83c843f8ca50bd94fbd3a1b997303837f9f52761b1b513a15b94acd30e927d8', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('a7891576-79cc-55ba-b2c0-66c00906e2e8', 'Pupus', 'Dewa 19', 'Bintang Lima', 305,
        'pupus.mp3', 'pupus.low.mp3', 'pupus.jpg',
        $lrc$[00:13.74] Aku tak mengerti
[00:17.06] Apa yang ku rasa
[00:20.99] Rindu yang tak pernah
[00:24.28] Begitu hebatnya
[00:27.60] Aku mencintaimu lebih dari yang kau tahu
[00:34.69] Meski kau takkan pernah tahu
[00:41.56] Aku persembahkan hidupku untukmu
[00:48.54] Telah kurelakan hatiku padamu
[00:55.49] Namun kau masih bisu
[00:58.59] Diam seribu bahasa
[01:02.23] Dan hati kecilku bicara
[01:09.70] Baru ku sadari
[01:14.96] Cintaku bertepuk sebelah tangan
[01:23.59] Kau buat remuk seluruh hatiku
[01:37.07] Semoga waktu akan mengilhami sisi hatimu yang beku
[01:43.99] Semoga akan datang keajaiban
[01:47.84] Hingga akhirnya kau pun mau
[01:50.50] Aku mencintaimu
[01:53.41] Lebih dari yang kau tahu
[01:57.39] Meski kau takkan pernah tahu
[02:04.91] Baru ku sadari
[02:10.02] Cintaku bertepuk sebelah tangan
[02:18.50] Kau buat remuk seluruh hatiku
[02:30.74] 
[03:03.13] Baru ku sadari
[03:08.35] Cintaku bertepuk sebelah tangan
[03:16.90] Kau buat remuk
[03:20.62] Seluruh hatiku
[03:28.29] 
[03:31.02] Baru ku sadari (ohh baru kusadari)
[03:36.65] Cintaku bertepuk sebelah tangan (bertepuk sebelah tangan)
[03:44.42] Kau buat remuk
[03:48.06] Seluruh hatiku
[03:55.53] 
[03:58.20] Hoooh hoooeaaaahh
[04:02.40]$lrc$,
        '{}', 6838607, 'ae9719329f09f1a4f9ae6dfd51c6ce401084c1ed70f5c3c62dd992cfd18ab56d', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('4ba4726c-590f-5c2a-8f82-ecc9c68c2ec6', 'Larut', 'Dewa 19', 'Bintang Lima', 248,
        'larut.mp3', 'larut.low.mp3', 'larut.jpg',
        $lrc$[00:13.87] Mungkin aku pernah juga merasakan cinta
[00:22.85] Tapi tak pernah seindah ini
[00:31.23] 
[00:34.79] Mungkin aku juga pernah merasakan rindu
[00:42.33] 
[00:44.44] Tapi tak pernah sedalam ini
[00:52.45] 
[00:55.62] Mungkin kamu takkan pernah percaya
[01:06.42] Bahwa sesungguhnya aku t'lah terjatuh
[01:18.28] 
[01:20.78] Kuakui, aku telah larut
[01:39.07] Larut ke dalam kamu yang kucintai
[01:54.49] 
[02:22.84] Mungkin kamu takkan pernah percaya
[02:33.16] Bahwa sesungguhnya aku t'lah terjatuh
[02:46.55] Kuakui (dan kuakui)
[02:54.74] (Aku telah larut) aku
[02:59.20] (Dan kuakui) telah larut
[03:04.36] (Aku telah larut)
[03:06.21] Larut ke dalam (larut ke dalam)
[03:10.97] Kamu (larut ke kamu) yang kucintai
[03:20.48] 
[03:24.63] Kuakui (dan kuakui)
[03:30.88] (Aku telah larut) aku telah larut
[03:36.11] (Dan kuakui) dan kuakui
[03:41.44] (Aku telah larut) aku telah larut
[03:46.32] (Larut ke dalam) larut ke kamu
[03:52.51] (Larut ke kamu) yang kucintai
[03:57.07]$lrc$,
        '{}', 5645311, '2070f16ef424a028946a26fe33da2c9baafa2e5fa422b9a7ec7d34e5bc7bca6c', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('f9f49d0d-ee7a-55a1-b84d-6d6ff61da22b', 'Cuek', 'Rizky Febian', 'Rizky Febian', 242,
        'cuek.mp3', 'cuek.low.mp3', 'cuek.jpg',
        $lrc$[00:18.86] Kadang ku kesal dengan sikapmu
[00:24.35] Yang s'lalu bertanya mana perhatianku
[00:30.36] Mungkin kau tak pernah merasakan
[00:35.55] Apa yang kulakukan di setiap pengorbananku
[00:40.58] S'lalu jadi yang kaumau
[00:43.63] Menjaga di setiap saat
[00:46.32] Tapi kau tak melihatnya
[00:52.84] Mana ada aku cuek
[00:55.68] Apalagi nggak mikirin kamu
[00:58.64] Tiap pagi-malam, ku s'lalu
[01:00.91] Memikirkan kamu
[01:04.13] Bukalah pintu hatimu
[01:06.93] Agar kau tahu isi hatiku
[01:09.89] Semua perjuanganku
[01:12.17] Tertuju padamu
[01:15.01] 
[01:19.86] Mungkin kau
[01:22.19] Tak pernah merasakan
[01:25.04] Apa yang kulakukan
[01:27.87] Di setiap pengorbananku
[01:30.16] S'lalu jadi yang kaumau
[01:33.06] Menjaga di setiap saat
[01:35.74] Tapi kau tak melihatnya
[01:42.26] Mana ada aku cuek
[01:45.14] Apalagi nggak mikirin kamu
[01:47.81] Tiap pagi-malam, ku s'lalu
[01:50.17] Memikirkan kamu
[01:53.58] Bukalah pintu hatimu
[01:56.31] Agar kau tahu isi hatiku
[01:59.28] Semua perjuanganku
[02:01.55] Tertuju padamu
[02:04.82] Ho-oh-oh-ah-ya
[02:10.64] Ho-oh-oh
[02:16.22] Ho-oh-oh-ah-ya
[02:21.87] Ho-oh-oh
[02:26.76] 
[02:29.09] Mungkin kau tak merasa
[02:31.69] Yang t'lah kuperlihatkan
[02:35.70] Rasa ingin kumilikimu
[02:40.23] Janganlah kau merasa
[02:43.03] Bahwa ku hanya main-main
[02:47.19] Tolong, dengarkanlah
[02:49.88] 
[02:52.85] Mana ada aku cuek ('tuk kali ini saja)
[02:55.65] Apalagi nggak mikirin kamu (kau yang mulai padaku)
[02:58.50] Tiap pagi-malam, ku s'lalu (hingga ku memilihmu)
[03:00.99] Memikirkan kamu (semua caraku)
[03:04.13] Bukalah pintu hatimu (hingga kau pun merasa)
[03:07.08] Agar kau tahu isi hatiku
[03:09.65] (Dan takkan meragu) semua perjuanganku
[03:12.03] Tertuju padamu (uh-uh-yeah)
[03:15.52] Bukalah pintu hatimu
[03:18.42] Izinkanlah ku merayu
[03:21.19] Bukalah pintu hatimu
[03:23.97] Jangan meragu
[03:26.76] Bukalah pintu hatimu
[03:29.65] Izinkanlah ku merayu
[03:32.41] Bukalah pintu hatimu
[03:35.25] Jangan meragu
[03:38.00] Mana ada aku cuek
[03:40.88] Apalagi nggak mikirin kamu
[03:43.56] Tiap pagi-malam, ku s'lalu
[03:45.99] Memikirkan kamu
[03:49.34] Bukalah pintu hatimu
[03:52.38] Agar kau tahu isi hatiku
[03:54.92] Semua perjuanganku
[03:57.25] Tertuju padamu
[03:58.48]$lrc$,
        '{}', 5661105, 'ca0b775a632883c76fc572884260033e2b97d5529aea8bc6ebf4291099d6065a', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('6d74e78c-394c-526d-8718-c5b22d09d1be', 'Indah Pada Waktunya', 'Rizky Febian', 'Rizky Febian', 239,
        'indah-pada-waktunya.mp3', 'indah-pada-waktunya.low.mp3', 'indah-pada-waktunya.jpg',
        $lrc$[00:01.82] Dalam harapku
[00:16.68] Dan inginku
[00:18.87] Kau ada di sana
[00:22.24] Di setiap langkahku
[00:24.56] Dan mimpiku
[00:26.65] Kau ada di sana
[00:30.24] Mungkin suatu saat nanti
[00:34.30] Kau dan aku bersama
[00:37.86] Berdua kita jalin kasih
[00:41.61] Dalam satu ikatan cinta
[00:46.47] Tuhan tolong jaga dirinya di sana
[00:52.83] Aku di sini 'kan menunggu
[00:56.98] Hingga diriku dan dirinya
[01:00.61] Indah pada waktunya
[01:03.64] Tuhan tolong jaga dirinya di sana
[01:08.12] Aku di sini 'kan menunggu
[01:11.61] Hingga diriku dan dirinya
[01:15.77] Indah pada waktunya
[01:20.06] 
[01:24.26] Kaulah hasratku
[01:26.75] Dan cintaku
[01:29.01] Kaulah segalanya
[01:31.77] Izinkan diriku
[01:33.92] Bersamamu
[01:36.39] Karena sesungguhnya
[01:39.73] Kurindukan dekapanmu
[01:43.62] Kujanjikan setia
[01:47.37] Berdua kita jalin kasih
[01:51.39] Dalam satu ikatan cinta
[01:57.80] Tuhan tolong jaga dirinya di sana
[02:04.01] Aku di sini 'kan menunggu
[02:08.12] Hingga diriku dan dirinya
[02:11.82] Indah pada waktunya
[02:13.61] Tuhan tolong jaga dirinya di sana
[02:19.39] Aku di sini 'kan menunggu
[02:23.06] Hingga diriku dan dirinya
[02:26.97] Indah pada waktunya
[02:32.34] Meski ku dan dirinya
[02:35.32] Terpisah jarak dan waktu
[02:39.57] Namun kuyakin
[02:41.11] Dirimu hanya untukku
[02:45.52] Tak perlu kau ragu kasih
[02:50.94] Kuyakin cinta kita 'kan abadi
[02:57.94] Dan indah pada waktunya
[03:05.21] Tuhan tolong jaga dirinya di sana
[03:10.15] Jaga dirinya
[03:12.18] Aku menunggu
[03:13.73] Hingga dirimu dan diriku (Indah pada waktunya)
[03:18.56] Tuhan tolong jaga dirinya di sana
[03:25.35] Aku di sini 'kan menunggu
[03:31.49] Hingga diriku dan dirinya
[03:34.32] Indah pada waktunya
[03:40.93]$lrc$,
        '{}', 5356204, 'ea62dab952a1b397a6a88c73a2a98387457108b8b1d345047bebc2396b420df9', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('561ce4b4-3a1a-58dd-b34e-e67f351391b6', 'Mari Bercerita', 'Payung Teduh', 'Dunia Batas', 302,
        'mari-bercerita.mp3', 'mari-bercerita.low.mp3', 'mari-bercerita.jpg',
        $lrc$[00:24.04] Seperti yang biasa kau lakukan
[00:30.48] Ditengah perbincangan kita
[00:34.35] Tiba-tiba kau terdiam
[00:40.23] Sementara ku sibuk menerka apa yang ada di fikiranmu
[00:50.34] 
[00:59.33] Sesungguhnya berbicara denganmu
[01:05.08] Tentang segala hal yang bukan tentang kita
[01:10.75] Mungkin tentang ikan paus di laut
[01:16.25] Atau mungkin tentang bunga padi di sawah
[01:22.87] Sungguh bicara denganmu tentang segala hal yang bukan tentang kita
[01:33.82] Selalu bisa membuat semua lebih bersahaja
[01:46.81] Malam jangan berlalu
[01:50.21] Jangan datang dulu terang
[01:53.44] Telah lama kutunggu
[01:55.76] Kuingin berdua dengan mu
[01:58.62] Biar pagi datang
[02:02.22] Setelah aku memanggil
[02:10.53] Terang
[02:12.62] Aihh, pencuri kau, terang (terang)
[02:17.01] 
[02:46.67] Sesungguhnya berbicara denganmu
[02:52.12] Tentang segala hal yang bukan tentang kita
[02:57.73] Mungkin tentang ikan paus di laut
[03:03.23] Atau mungkin tentang bunga padi di sawah
[03:09.98] Sungguh bicara denganmu
[03:14.15] Tentang segala hal yang bukan tentang kita
[03:20.89] Selalu bisa membuat semua lebih bersahaja
[03:29.83] 
[03:33.74] Malam jangan berlalu
[03:36.79] Jangan datang dulu terang
[03:39.97] Telah lama kutunggu
[03:42.68] Kuingin berdua denganmu
[03:45.68] Biar pagi datang
[03:49.10] Setelah aku memanggil
[03:57.43] Terang
[03:59.87] Malam jangan berlalu
[04:02.26] Jangan datang dulu terang
[04:04.86] Telah lama kutunggu
[04:07.61] Kuingin berdua denganmu
[04:10.64] Biar pagi datang
[04:14.22] Setelah aku memanggil
[04:22.47] Terang
[04:23.81] Aihh, pencuri kau, terang (terang)
[04:30.75] Malam jangan berlalu (terang)
[04:36.38] Ingin berdua dengan mu (terang)
[04:42.84] Aihh, pencuri kau, terang
[04:51.80]$lrc$,
        '{}', 6837716, 'bcd97cf1fdb8349b04543b2846700c6bc7bb4d76594d685894f60a611d4d44c8', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('13bcc176-0b80-5a5d-bfab-e114b5c088a1', 'Pilu Membiru', 'Kunto Aji', 'Mantra Mantra', 252,
        'pilu-membiru.mp3', 'pilu-membiru.low.mp3', 'pilu-membiru.jpg',
        $lrc$[00:11.93] Akhirnya, aku lihat lagi
[00:17.59] Sederhana, tanpa banyak cela
[00:21.98] Wangimu berlalu
[00:35.07] Akhirnya, aku lihat lagi
[00:40.76] Jemarimu yang bergerak bebas
[00:45.00] Seiring tawamu
[00:58.13] Tak ada yang seindah matamu
[01:04.05] Hanya rembulan
[01:09.76] Tak ada yang selembut sikapmu
[01:15.59] Hanya lautan
[01:21.28] Tak tergantikan
[01:25.80] Oh, walau kita tak lagi saling menyapa
[01:38.69] Akhirnya, aku lihat lagi
[01:44.66] Akhirnya, aku temui, oh-oh
[01:54.24] Tercekat lidahku
[01:58.29] 
[02:13.69] Masih banyak yang belum sempat
[02:18.49] Aku katakan padamu
[02:25.13] Masih banyak yang belum sempat
[02:30.10] Aku sampaikan padamu
[02:36.86] Masih banyak yang belum sempat
[02:41.70] Aku katakan padamu
[02:48.67] Masih banyak yang belum sempat
[02:53.39] Aku sampaikan padamu (padamu)
[03:00.14] Masih banyak yang belum sempat
[03:04.90] Aku katakan padamu
[03:11.71] Masih banyak yang belum sempat
[03:16.59] Aku sampaikan padamu
[03:23.21] Tak ada yang seindah matamu
[03:29.12] Hanya rembulan
[03:34.90] Tak ada yang selembut sikapmu
[03:40.83] Hanya lautan
[03:46.46] Tak tergantikan
[03:51.00] Oh, walau kita tak lagi saling menyapa
[04:06.52]$lrc$,
        '{}', 5402967, 'a81134ec8982eee168572ca84a093baed329bb42d58ac15f4ef37c7c6fb628ba', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('bcb2d12b-3aa8-5aa5-ac0d-c3b75043458c', 'Diri', 'Tulus', 'Gajah', 240,
        'diri.mp3', 'diri.low.mp3', 'diri.jpg',
        $lrc$[00:00.46] Hari ini
[00:03.12] Kau berdamai dengan dirimu sendiri
[00:10.25] Kau maafkan
[00:12.83] Semua salahmu ampuni dirimu
[00:20.42] Hari ini
[00:23.14] Ajak lagi dirimu bicara mesra
[00:30.40] Berjujurlah
[00:33.00] Pada dirimu, kau bisa percaya
[00:38.44] 
[00:40.91] Maafkan semua yang lalu
[00:45.92] Ampuni hati kecilmu
[00:50.89] 
[00:53.63] Luka, luka, hilanglah luka
[00:58.69] Biar tent'ram yang berkuasa
[01:02.98] Kau terlalu berharga untuk luka
[01:08.37] Katakan pada dirimu
[01:12.95] Semua baik-baik saja
[01:20.30] Bisikkanlah
[01:23.03] Terima kasih pada diri sendiri
[01:30.24] Hebat dia
[01:33.06] Terus menjagamu dan sayangimu
[01:40.39] Suarakan
[01:42.98] Bilang padanya, jangan paksakan apa pun
[01:50.20] Suarakan
[01:53.19] Ingatkan terus aku makna cukup
[01:58.49] 
[02:01.16] Luka, luka, hilanglah luka
[02:06.14] Biar senyum jadi senjata
[02:10.69] Kau terlalu berharga untuk luka
[02:15.79] Katakan pada dirimu
[02:20.53] Semua baik-baik saja
[02:25.03] 
[02:28.60] Bila lelah, menepilah
[02:34.56] 
[02:38.56] Hayati alur napasmu
[02:45.36] 
[02:51.19] Luka, luka, hilanglah luka
[02:56.07] Biar tent'ram yang berkuasa
[03:00.69] Kau terlalu berharga untuk luka
[03:05.94] Katakan pada dirimu
[03:10.40] Semua baik-baik saja
[03:13.81] Luka, luka, hilanglah luka
[03:18.69] Biar senyum jadi senjata
[03:22.91] Kau terlalu berharga untuk luka
[03:28.32] Katakan pada dirimu
[03:32.90] Semua baik-baik saja
[03:37.83] Semua baik-baik saja
[03:41.05]$lrc$,
        '{}', 5205373, '0505578a02dc36aee51292977429357c3455509d76b611b5984549b53fea5b2f', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('ba8ad1e2-911a-5721-9513-155eff98cd49', 'Teman Hidup', 'Tulus', 'Gajah', 225,
        'teman-hidup.mp3', 'teman-hidup.low.mp3', 'teman-hidup.jpg',
        $lrc$[00:06.84] Dia indah, peretas gundah
[00:12.59] Dia yang selama ini kunanti
[00:17.92] Pembawa sejuk, pemanja rasa
[00:23.74] Dia yang selalu ada untukku
[00:28.78] Di dekatnya aku lebih tenang
[00:33.96] Bersamanya jalan lebih terang
[00:40.13] Ho-ou woo
[00:46.03] Tetaplah bersamaku jadi teman hidupku
[00:52.88] Berdua kita hadapi dunia
[00:58.15] Kau milikku, milikmu kita satukan tuju
[01:04.85] Bersama arungi derasnya waktu
[01:12.08] Kau milikku, ku milikmu
[01:17.12] Kau milikku, ku milikmu
[01:24.12] 
[01:46.91] Di dekatnya aku lebih tenang
[01:52.11] Bersamanya jalan lebih terang
[01:58.24] Tetaplah bersamaku jadi teman hidupku
[02:05.06] Berdua kita hadapi dunia
[02:10.73] Kau milikku, milikmu kita satukan tuju
[02:16.93] Bersama arungi derasnya waktu
[02:23.03] Bila di depan nanti
[02:27.92] Banyak cobaan untuk kisah cinta kita
[02:34.07] Jangan cepat menyerah
[02:39.62] Kau punya aku, kupunya kamu, selamanya
[02:47.13] Akan begitu
[02:50.43] Tetaplah bersamaku jadi teman hidupku
[02:57.78] Berdua kita hadapi dunia
[03:02.85] Kau milikku, milikmu kita satukan tuju
[03:09.09] Bersama arungi derasnya waktu
[03:19.04] Kau milikku, ku milikmu
[03:25.19] Kau jiwa yang selalu aku puja
[03:36.19]$lrc$,
        '{}', 4845628, '0f5b1a469ef5c8424b9e4670d8f853a103a8814dd0ec7aeb7acd1060f6e73434', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('7a40f79f-a187-58ef-b144-b5ac3dd29c5f', 'Sewindu', 'Tulus', 'Gajah', 240,
        'sewindu.mp3', 'sewindu.low.mp3', 'sewindu.jpg',
        $lrc$[00:02.52] Sudah sewindu ku di dekatmu
[00:07.53] Ada di setiap pagi, di sepanjang harimu
[00:13.21] Tak mungkin bila engkau tak tahu
[00:17.88] Bila ku menyimpan rasa yang kupendam sejak lama
[00:23.69] Setiap pagi kumenunggu di depan pintu
[00:28.39] Siapkan senyum terbaikku agar cerah harimu
[00:34.29] Cukup bagiku melihatmu tersenyum manis
[00:38.92] Di setiap pagimu, siangmu, malammu
[00:44.03] Sesaat dia datang pesona bagai pangeran
[00:49.58] Dan beri kau harapan bualan cinta di masa depan
[00:54.45] Dan kau lupakan aku semua usahaku
[00:59.74] Semua pagi kita, semua malam kita
[01:05.50] Oh tak akan lagi kumenunggumu di depan pintu
[01:15.99] Dan tak ada lagi tutur manis kumerayumu
[01:28.20] 
[01:31.02] Setiap pagi kumenunggu di depan pintu
[01:35.98] Siapkan senyum terbaikku agar cerah harimu
[01:41.85] Cukup bagiku melihatmu tersenyum manis
[01:46.52] Di setiap pagimu, siangmu, malammu
[01:51.91] Sesaat dia datang pesona bagai pangeran
[01:57.02] Dan beri kau harapan bualan cinta di masa depan
[02:02.29] Dan kau lupakan aku semua usahaku
[02:07.37] Semua pagi kita, semua malam kita
[02:13.05] Oh tak akan lagi kumenunggumu di depan pintu
[02:23.65] Dan tak ada lagi tutur manis kumerayumu
[02:34.21] Oh tak akan lagi kumenunggumu di depan pintu
[02:44.65] Dan tak ada lagi tutur manis kumerayumu
[02:55.10] Jujur memang sakit di hati
[02:59.98] Bila kini nyatanya kau memilih dia
[03:05.56] Takkan lagi kusebodoh ini
[03:10.38] Larut di dalam angan-angan tanpa tujuan
[03:19.34] Oh tak akan lagi kumenunggumu di depan pintu
[03:28.88] Dan tak ada lagi tutur manis kumerayumu
[03:40.42] Oh tak akan lagi kumenunggumu di depan pintu
[03:49.65] Dan tak ada lagi tutur manis kumerayumu
[03:55.96]$lrc$,
        '{}', 5323023, 'fe6d97407522ede60b691fb2c445f3c3aa93cb4e69236b1ec052f93b740bb200', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('93b410cd-8c8b-5b99-8914-1d825769e1c9', 'Jangan Cintai Aku Apa Adanya', 'Tulus', 'Gajah', 221,
        'jangan-cintai-aku-apa-adanya.mp3', 'jangan-cintai-aku-apa-adanya.low.mp3', 'jangan-cintai-aku-apa-adanya.jpg',
        $lrc$[00:14.21] 'Tak sulit mendapatkanmu
[00:19.67] Karena sejak lama kau pun mengincarku
[00:25.84] 'Tak perlu lama-lama, 'tak perlu banyak tenaga
[00:31.27] Ini terasa mudah
[00:35.73] Kau terima semua kurangku
[00:40.30] 
[00:42.46] Kau 'tak pernah marah bila 'ku salah
[00:48.56] Kau selalu memuji apapun hasil tanganku
[00:54.18] Yang tidak jarang payah
[00:59.08] Jangan cintai aku apa adanya, jangan
[01:10.26] Tuntutlah sesuatu biar kita jalan ke depan, yeah
[01:23.75] 
[01:34.17] Kau terima semua kurangku
[01:40.37] Kau 'tak pernah marah bila 'ku salah
[01:46.03] Kau selalu memuji apapun hasil tanganku
[01:51.81] Yang tidak jarang payah
[01:55.96] Jangan cintai aku apa adanya, jangan
[02:07.65] Tuntutlah sesuatu biar kita jalan ke depan
[02:19.19] Aku ingin lama jadi petamu
[02:25.06] Aku ingin jadi jagoanmu, oh
[02:34.69] Jangan cintai aku apa adanya, jangan
[02:46.23] Tuntutlah sesuatu biar kita jalan ke depan, oh
[02:57.79] Jangan cintai aku apa adanya, jangan, oh
[03:08.93] Tuntutlah sesuatu biar kita jalan ke depan, yeah
[03:19.69]$lrc$,
        '{}', 4881348, '3dd5f76273f61f2c7d9125d6be3d6a4caf59f3a4bc1a06afa26565311305bb0d', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('17688f1e-8b2e-54b1-a8b3-925dc311ac43', 'Kelana', 'Tulus', 'Monokrom', 193,
        'kelana.mp3', 'kelana.low.mp3', 'kelana.jpg',
        $lrc$[00:22.20] Terjebak di dalam baja beroda
[00:26.14] Di bawah raksasa tinggi
[00:28.92] Dihantui bayang-bayang kelam
[00:32.15] Berebut udara jernih di ramai kota menggantung
[00:37.22] Mimpi yang entah di mana
[00:42.40] Kita ke mana
[00:44.20] Mau ke mana
[00:46.52] Hendak mencari apa
[00:49.10] Menumpuk untuk apa
[00:52.20] Kita ke mana
[00:54.40] Mau ke mana
[00:56.48] Hendak mencari apa
[00:59.38] Menumpuk untuk apa
[01:03.10] Terik di mata dingin di raga
[01:07.16] Keringat untuk apa
[01:10.06] Dihantui ringkih lelah badan
[01:13.28] Berjuta alasan untuk kulari pergi berjuta alasan tetap di sini hm
[01:23.30] Kita ke mana
[01:25.36] Mau ke mana
[01:27.26] Hendak mencari apa
[01:30.24] Menumpuk untuk apa
[01:32.87] Kita ke mana
[01:35.58] Mau ke mana
[01:37.65] Hendak mencari apa
[01:40.49] Menumpuk untuk apa
[01:44.25] Lihat langit di balik jendela bening yang jadi
[01:46.89] Arena juang belasan jam tiap hariku
[01:49.89] Hariku
[01:53.54] Di mana mimpiku
[01:58.71] Di mana depan dulu yang kujadikan alamat tuju
[02:08.05] Hu
[02:14.92] Kita ke mana
[02:16.90] Mau ke mana
[02:18.96] Hendak mencari apa
[02:21.94] Menumpuk untuk apa
[02:25.12] Mimpimu
[02:27.42] Mimpinya
[02:29.96] Mimpimu
[02:32.40] Mimpinya
[02:35.15] Mimpimu
[02:37.52] Mimpinya
[02:40.14] Mimpimu
[02:42.62] Mimpinya
[02:46.20] Kita ke mana
[02:48.20] Mau ke mana
[02:49.96] Hendak mencari apa
[02:52.96] Menumpuk untuk apa
[02:55.53] Kita ke mana
[02:58.22] Mau ke mana
[03:00.32] Hendak mencari apa
[03:03.24] Menumpuk uang untuk apa$lrc$,
        '{}', 4905357, 'dd9c46bfdfa67900e122b662d38d39a2bb862186c379d85b28f26fe4d1488a1d', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('f5356cf9-311d-5180-a017-ebb436879f23', 'Puisi', 'Fourtwnty', 'Ego & Fungsi Otak', 353,
        'puisi.mp3', 'puisi.low.mp3', 'puisi.jpg',
        $lrc$[00:59.46] Rebahkan lelah tubuh
[01:05.97] Di tempat tinggi tak berpenghuni
[01:11.66] Lupakan sejenak masalah duniamu
[01:17.52] Lembut sang awan kan menyambutmu
[01:23.61] 
[01:26.81] Bermimpi ku berada
[01:32.65] Di tempat indah yang tak terjamah
[01:38.54] Hanya ada ku dan teman-temanku
[01:44.58] Mimpi-mimpi tak seperti mimpi
[01:51.40] 
[01:53.85] Bahagia, bahagiaku cukup sederhana
[02:05.69] Tak terhingga, sekalipun harta dan tahta
[02:17.62] Tak sanggup membayarnya
[02:24.28] Bercanda dan tertawa
[02:29.64] Berbagi apa saja yang ada
[02:35.38] Tak terfikir dunia
[02:38.46] Tak peduli juga apa yang ada di bawah sana
[02:47.63] Hmm-mm
[02:50.97] Bahagia, bahagiaku cukup sederhana
[03:02.77] Tak terhingga sekalipun harta dan tahta
[03:15.05] Bahagia, bahagiaku cukup sederhana
[03:26.56] Tak terhingga sekalipun harta dan tahta
[03:37.96] Tak sanggup membayarnya
[03:43.90] 
[04:42.05] Pejamkan mata jiwa
[04:47.96] Alam indah penghantar tidurku
[04:53.52] Memuji karyamu lewat kalimatku
[04:59.69] Dengarkanlah puisi alamku
[05:05.23] Dengarkanlah puisi alamku
[05:11.36] 
[05:13.55] Puisi Alam
[05:19.14] Puisi Alamku
[05:25.18] Puisi Alam
[05:28.23]$lrc$,
        '{}', 8130604, '3b9ddb94efbfcf06adcce7aac78d3798b4f91e00461310aea163d3752f6e742a', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

insert into public.sb_songs
    (id, title, artist, album, duration_sec, audio_path, audio_low_path, cover_path,
     lyrics_lrc, credits, size_bytes, sha256, is_active)
values ('c713817b-1a4f-59f7-be08-17716eb24818', 'Hitam Putih', 'Fourtwnty', 'Ego & Fungsi Otak', 251,
        'hitam-putih.mp3', 'hitam-putih.low.mp3', 'hitam-putih.jpg',
        $lrc$[00:17.07] Bagai langit dan bumi
[00:24.48] Yang tak pernah sealam
[00:32.78] Bagai hitam dan putih
[00:40.40] Yang tak pernah sewarna
[00:48.33] Hanya kita yang merasakannya
[01:00.89] 
[01:04.57] Belajar melepaskan dirinya
[01:12.36] Walau setengahku bersamanya
[01:20.66] Ku yakin kita kan terbiasa
[01:28.51] Walau inti jiwa tak terima
[01:36.84] Bagai air dan api
[01:44.52] Yang tak pernah senyawa
[01:52.77] Bagai timur dan barat
[02:00.51] Yang tak pernah searah
[02:08.85] Belajar melepaskan dirinya
[02:16.78] Walau setengahku bersamanya
[02:24.63] Kuyakin kita kan terbiasa
[02:32.49] Walau inti jiwa tak terima
[02:39.58] 
[02:41.66] Hu-uu-uu-uu
[02:49.77] Hu-uu-uu-uu
[02:56.62] Hu-uu-uu-uu
[03:04.19] Hu-uu-uu-uu
[03:08.75] 
[03:12.87] Belajar melepaskan dirinya
[03:18.74] 
[03:20.89] Walau setengahku bersamanya
[03:28.81] Ku yakin kita kan terbiasa
[03:36.60] Walau inti jiwa tak terima
[03:44.12] Tak terima tak terima
[03:46.10] Tak terima tak terima
[03:48.26] Tak terima tak terima
[03:50.52] Tak terima tak terima
[03:52.04] Tak terima tak terima
[03:54.15] Tak terima tak terima
[03:55.90] Tak terima tak terima
[04:00.02] Tak terima tak terima
[04:00.39]$lrc$,
        '{}', 5786407, '77c57ae566c04b613c3a549d5e69529ce16103fc6c667975285851de228ccdbe', true)
on conflict (id) do update set
    title = excluded.title, artist = excluded.artist, album = excluded.album,
    duration_sec = excluded.duration_sec, audio_path = excluded.audio_path,
    audio_low_path = excluded.audio_low_path, cover_path = excluded.cover_path,
    lyrics_lrc = excluded.lyrics_lrc, credits = excluded.credits,
    size_bytes = excluded.size_bytes, sha256 = excluded.sha256, is_active = true;

commit;