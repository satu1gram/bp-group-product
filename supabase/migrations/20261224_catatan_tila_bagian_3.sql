-- ============================================================
-- Catatan Tila: bagian 3 dari 4 Rabu pagi (Akbar & Tila), terbit dengan tanggal asli (backdate).
-- Jalankan di Supabase → SQL Editor. Aman dijalankan ulang (slug yang sudah ada dilewati).
-- Sumber naskah: docs/catatan-tila-siap-publish.md dan docs/catatan-tila-siap-publish-2.md
-- Semua tulisan langsung berstatus 'published'. Ganti ke 'draft' di kolom status bila ingin
-- meninjau dulu di /admin sebelum tayang. Gambar sampul belum ada (bisa ditambah di /admin).
-- ============================================================

alter table public.articles
  add column if not exists category text
  check (category is null or category in ('kisah', 'produk', 'sehat', 'bisnis', 'gaya-hidup'));

insert into public.articles (slug, title, excerpt, content, audience, category, status, published_at)
values('tawakal-pembuka-semua-ikhtiar', 'Tawakal: Pembuka Semua Ikhtiar', 'Tawakal bukan pilihan terakhir setelah lelah berusaha, melainkan pembuka setiap ikhtiar. Doa yang diajarkan Rasulullah ﷺ saat keluar rumah.',
$art$> "...Barangsiapa bertakwa kepada Allah, niscaya Dia akan membukakan jalan keluar baginya, dan memberinya rezeki dari arah yang tidak disangka-sangka. Barangsiapa bertawakal kepada Allah, niscaya Allah akan mencukupkan (keperluan)nya." (QS. Ath-Thalaq: 2-3)

Kita sering mendengar tawakal itu dilakukan **setelah** berusaha. Padahal tawakal adalah **kunci pembuka** semua beban dan amanah yang kita pikul. Para nabi mencontohkannya: pertolongan Allah datang justru di saat kepasrahan tertinggi. Tawakal bukan pilihan pamungkas saat keringat dan tenaga sudah terkuras, melainkan **pemula** setiap ikhtiar.

## Doa saat keluar rumah

> بِسْمِ اللَّهِ، تَوَكَّلْتُ عَلَى اللَّهِ، وَلَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ
>
> *Bismillahi tawakkaltu 'alallah, wa laa haula wa laa quwwata illa billah.*
> "Dengan nama Allah, aku bertawakal kepada Allah. Tiada daya dan kekuatan kecuali dengan pertolongan Allah."

Rasulullah ﷺ mengabarkan bahwa orang yang membacanya ketika keluar rumah akan dikatakan kepadanya, "Engkau telah diberi petunjuk, dicukupi, dan dilindungi." (HR. Abu Dawud dan Tirmidzi)

Kalau tawakalnya sudah dari awal, kita bisa lebih semangat berikhtiar karena yakin Allah membersamai langkah kita. Siapa pun dan apa pun yang datang, semua sudah diatur-Nya. Semuanya anugerah.

> "Dan ingatlah ketika Tuhanmu memaklumkan: Sesungguhnya jika kamu bersyukur, niscaya Aku akan menambah (nikmat) kepadamu, tetapi jika kamu mengingkari (nikmat-Ku), maka sesungguhnya azab-Ku sangat berat." (QS. Ibrahim: 7)

Tetap semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'konsumen', 'kisah', 'published', '2025-09-24T04:30:00+07'),
('7-keajaiban-rezeki-ringkasan-buku-ippho-santosa', '7 Keajaiban Rezeki: Ringkasan Buku Ippho Santosa', 'Tujuh pokok dari buku "7 Keajaiban Rezeki" karya Ippho Santosa, dari mengenali diri sampai pelangi ikhtiar.',
$art$Buku **"7 Keajaiban Rezeki"** karya Ippho Santosa menawarkan pendekatan meningkatkan rezeki dan meraih kesuksesan dengan sentuhan spiritual dan kekuatan otak kanan. Tujuh pokoknya:

**1. Sidik Jari Kemenangan** *(lingkar diri)*
Setiap orang unik dan punya potensi yang perlu ditemukan dan dikembangkan. Kenali kekuatan diri dan manfaatkan untuk meraih sukses.

**2. Sepasang Bidadari** *(lingkar keluarga)*
Orang tua dan pasangan hidup adalah sumber dukungan dan doa yang kuat. Menjaga hubungan baik dengan mereka membuka pintu rezeki.

**3. Golongan Kanan** *(lingkar diri)*
Berpikir positif, kreatif, dan berani mengambil risiko yang terukur. Mengubah pola pikir membantu meraih sukses.

**4. Simpul Perdagangan** *(lingkar sesama)*
Berdagang adalah salah satu pintu rezeki. Membangun hubungan baik dan menciptakan nilai bagi orang lain meningkatkan peluang.

**5. Perisai Langit** *(lingkar diri)*
Menjaga diri dengan amalan spiritual: sedekah, salat, zikir.

**6. Pembeda Abadi** *(lingkar diri)*
Memiliki keunikan dan keahlian khusus yang membuat kita unggul.

**7. Pelangi Ikhtiar** *(lingkar diri)*
Ikhtiar sungguh-sungguh yang digabung tawakal, doa, dan kekuatan otak kanan.

Semoga dengan mengoptimalkan potensi diri, menjaga hubungan baik, dan beramal ikhlas, Allah izinkan kita menjemput keajaiban rezeki. Yuk dipraktikkan, Bismillah ✊

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'konsumen', 'kisah', 'published', '2025-11-19T04:30:00+07'),
('ilmu-thaif-tidak-ada-kebaikan-yang-sia-sia', 'Ilmu Thaif: Tidak Ada Kebaikan yang Sia-sia', 'Dari peristiwa Thaif, kita belajar bahwa setiap kebaikan pasti berbalas, walau hasilnya tidak langsung terlihat. Hikmah untuk siapa pun yang sedang berjuang.',
$art$## Tahun kesedihan

Pada tahun ke-10 kenabian, setelah wafatnya istri tercinta, Sayyidah Khadijah ra, dan paman yang selalu melindunginya, Abu Thalib, Rasulullah ﷺ berada dalam kondisi yang sangat sulit.

Di saat kaum Quraisy terus menekan dakwah, Rasulullah ﷺ berusaha mencari dukungan dari luar kota, dan Thaif menjadi pilihannya. Thaif terletak sekitar 90 km di tenggara Makkah. Beliau menempuh perjalanan dengan berjalan kaki, melewati bukit dan lembah, bersama sahabatnya, Zaid bin Haritsah ra.

Namun di Thaif, para pemimpin menolak dakwah beliau mentah-mentah. Lebih dari itu, mereka menghasut penduduk, termasuk anak-anak, untuk melempari beliau dengan batu. Rasulullah ﷺ terluka, dan Zaid bin Haritsah ra yang berusaha melindungi pun terluka parah.

## Setelah duka, datang karunia

Peristiwa Thaif memang melahirkan duka mendalam. Tetapi setelah itu, Allah SWT memberikan karunia luar biasa:

1. **Isra' Mi'raj.** Allah memperjalankan Rasulullah ﷺ dari Masjidil Haram ke Masjidil Aqsha, lalu naik ke Sidratul Muntaha, dalam waktu satu malam.
2. **Terbukanya pintu Madinah.** Dari "kegagalan" di Thaif, Allah bukakan Madinah. Penduduknya menyambut beliau dengan suka cita, mencintai, merindukan, dan rela berkorban jiwa, raga, dan harta.
3. **Doa yang terkabul.** Rasulullah ﷺ menolak tawaran malaikat untuk membinasakan penduduk Thaif dan berharap dari keturunan mereka lahir orang-orang yang menyembah Allah semata. Hingga kini, penduduk Thaif dikenal sebagai masyarakat Muslim.

## Ilmu Thaif

Inilah **ilmu Thaif**: tidak ada kebaikan yang sia-sia. Setiap kebaikan pasti berbalas kebaikan.

Kalau saat ini perjuangan terasa berat dan belum ada hasil, sudah menawarkan ke sana kemari sering ditolak, belum ada pesanan, belum punya mitra, atau sudah mendampingi tapi masih adem ayem, ingatlah kisah ini. Perjuangan kita tidak ada apa-apanya dibandingkan perjuangan beliau. Ingatlah juga bahwa setiap kebaikan yang kita tanam, Insyaa Allah berbuah, dan panennya manis di waktu yang istimewa.

Tugas kita: terus berusaha, terus belajar, terus menawarkan sampai tidak mudah baper, dan terus berikhtiar. Yakinlah Allah akan datangkan hasil yang penuh berkah: pelanggan setia, mitra yang tangguh, atau berbagai bentuk kebaikan lainnya.

Hati yang makin tenang, pikiran yang selalu berprasangka baik, tubuh yang sehat, lisan yang berdzikir dan bersalawat, hubungan yang makin baik dengan pasangan, orang tua, anak, dan orang sekitar. Masyaa Allah.

Yuk terus bergerak. Saling support, saling menguatkan, saling mengingatkan, dan saling mendoakan.

> I ❤️ the process. Proses tidak akan mengkhianati hasil.

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'konsumen', 'kisah', 'published', '2026-01-21T04:30:00+07'),
('ayo-olahraga-cukup-15-menit-sehari', 'Ayo Olahraga! Cukup 15 Menit Sehari', 'Sibuk bukan alasan. Olahraga ringan 15 menit setiap hari sudah bisa menjadi kebiasaan sehat untuk seluruh keluarga.',
$art$Kita semua tahu pentingnya olahraga. Tapi sudah rutin? 😊

Pola hidup sehat tidak hanya soal makan bergizi dan istirahat cukup, tetapi juga **gerak badan**. Olahraga membantu menjaga fungsi tubuh, meningkatkan stamina, dan baik untuk kesehatan mental.

"Tapi saya sibuk sekali. Pekerjaan rumah banyak, harus ke kantor, mengajar... waktu libur untuk istirahat."

Bismillah, **bisa** 😃 Cukup **15 menit sehari** untuk olahraga ringan, misalnya:

- jalan kaki di sekitar rumah,
- push-up atau sit-up,
- naik-turun tangga,
- mengikuti senam, workout, atau yoga dari YouTube (ini yang kami lakukan di rumah).

Pola hidup sehat tidak hanya bermanfaat bagi diri sendiri, tetapi menularkan energi positif kepada keluarga, teman, dan orang-orang di sekitar kita.

Olahraga juga bentuk syukur atas nikmat sehat yang Allah karuniakan, dan investasi agar atas izin-Nya kita bisa membersamai anak-anak tumbuh tanpa merepotkan mereka.

> "Mukmin yang kuat lebih baik dan lebih dicintai Allah daripada mukmin yang lemah..." (HR. Muslim)

Semangat sehat dan saling mendoakan ya ✊

**Akbar & Tila**$art$,
'konsumen', 'sehat', 'published', '2026-02-04T04:30:00+07'),
('ramadhan-bagi-pengusaha-luruskan-niat-jaga-disiplin', 'Ramadhan bagi Pengusaha: Luruskan Niat, Jaga Disiplin', 'Bagaimana tetap maksimal beribadah dan tetap maksimal berusaha selama Ramadhan? Dua kuncinya: niat dan disiplin.',
$art$Tinggal hitungan hari, Ramadhan datang menyapa. Bulan yang ditunggu umat Islam di seluruh dunia, bulan dibukanya pintu-pintu surga dan ditutupnya pintu-pintu neraka.

Lalu, sebagai pengusaha, bagaimana agar ibadah Ramadhan tetap maksimal **dan** usaha tetap berjalan baik?

## 1️⃣ Luruskan niat dan pola pikir

Kita sepakat bahwa setiap ikhtiar usaha, Insyaa Allah bernilai ibadah. Jangan dikotak-kotakkan: seolah menyapa pelanggan, menawarkan produk, dan menjawab pesan hanya urusan dunia.

Niatkan semuanya untuk sedekah ilmu, mengajak kepada amal saleh, dan saling mengingatkan dalam kebaikan dan kesabaran, apalagi bila bidang kita berkaitan dengan kebutuhan dasar manusia.

Jangan mengejar hasil semata, karena hati sering jadi bergantung kepada manusia. Niatkan berbagi manfaat dan kebaikan, biarkan Allah yang mengatur rezekinya.

## 2️⃣ Disiplin

Agenda Ramadhan terasa lebih padat: memasak untuk keluarga, kegiatan di masjid, salat tarawih, target tilawah yang lebih banyak. Bukan berarti waktu usaha jadi tidak maksimal. Justru inilah sarana dari Allah untuk melatih disiplin mengatur waktu, jadwal, tenaga, dan pikiran.

Waktu bersantai, scroll media sosial, atau mengobrol terlalu lama otomatis berkurang. Susunlah jadwal dari sekarang, mulai dari bangun tahajud sampai selesai tarawih. Patuhi jadwal itu, dan nikmati kedisiplinan selama 30 hari sebagai bekal naik kelas di bulan-bulan berikutnya.

Seperti Gatotkaca yang ditempa di Kawah Candradimuka, begitulah kita menjalani Ramadhan: kuat, tangguh, dan tidak banyak alasan. Bismillah, bisa dan harus bisa!

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'mitra', 'bisnis', 'published', '2026-02-11T04:30:00+07'),
('5-minute-rules-lawan-kebiasaan-menunda', '5 Minute Rules: Lawan Kebiasaan Menunda', 'Menunda itu menumpuk. Empat langkah sederhana "5 Minute Rules" untuk mulai mengerjakan hal yang selama ini kita tunda, cukup lima menit.',
$art$Salah satu ciri pemenang adalah tidak suka menunda pekerjaan. Tapi sayangnya kita pernah, dan mungkin cukup sering, menunda. Astaghfirullahal'adziim.

## Mengapa kita menunda?

Biasanya karena beberapa hal:

- **Merasa yang ditunda hal kecil.** "Ah, nanti saja bisa. Nanti juga selesai."
- **Merasa yang ditunda terlalu besar.** "Wah, saya tidak mampu. Terlalu berat."
- **Menyepelekan.** Ini yang paling sering. Apalagi kalau ditunda ternyata tetap selesai, lama-lama jadi ketagihan.

Ketika menunda menjadi kebiasaan, hal kecil menumpuk. PR yang sebenarnya mudah jadi berat diselesaikan.

## 4 langkah 5 Minute Rules

**1. Seketika lawan.** Saat terbesit pikiran ingin menunda, langsung berdiri dan berjanji pada diri sendiri: kerjakan sekarang.

**2. Nyalakan timer.** Cari tempat yang kondusif, lalu nyalakan timer di HP atau jam tangan. Cukup 5 menit saja. Yap, 5 menit saja!

**3. Fokus dan itqon selama 5 menit.** Selama timer berjalan, fokus penuh pada satu tugas. Misalnya membalas pesan pelanggan, memasang status, mendoakan teman, atau mengisi daftar calon pembeli. Otak pun mendukung karena "ah, cuma 5 menit". Dan lima menit itu justru menjadi **itqon**: teliti, hati-hati, sepenuh hati, bermutu tinggi, dan sulit disaingi.

**4. Tanya perasaan.** Begitu timer berbunyi, tanyakan pada diri sendiri: enak tidak mengerjakan ini? Biasanya kita tidak langsung berhenti, malah ingin menambah waktu.

Kalau sudah begitu, Alhamdulillah tugas berhasil dijalankan dan tidak ditunda. Yang berat itu memang memulainya. Hehehe.

## Perbanyak dzikir

"Ya Allah, aku berlindung kepada-Mu dari rasa gelisah dan sedih, aku berlindung kepada-Mu dari kelemahan dan kemalasan, aku berlindung kepada-Mu dari sifat pengecut dan bakhil, aku berlindung kepada-Mu dari tekanan utang, dan dari kesewenang-wenangan orang." Aamiin.

Salam semangat,
**Akbar & Tila**$art$,
'konsumen', 'gaya-hidup', 'published', '2026-04-29T04:30:00+07'),
('merasa-memiliki-jadilah-pemilik-usahamu', 'Merasa Memiliki: Jadilah Pemilik Usahamu', 'Pedagang toko kelontong berkata "ini toko saya" dengan percaya diri. Bagaimana kalau kita pun merasa sebagai pemilik usaha sendiri?',
$art$Kalau kita ditanya, "Siapa yang punya usaha ini?" apa jawaban kita? 😊

## Reseller atau pemilik?

Sering kali kita masih menganggap diri sekadar "reseller-nya Leader", "agen-nya Kak A", atau "agen-nya Pak B". Kita belum benar-benar merasa, *ini usaha saya, saya pemiliknya*.

Kalau usaha kita belum tumbuh seperti harapan, bisa jadi salah satu sebabnya adalah **kurang merasa memiliki**.

## Belajar dari toko kelontong

Lihat penjual di toko kelontong dekat rumah. Beliau menjual beras, gula, minyak goreng, atau gas elpiji, yang semuanya sebenarnya produk orang lain. Tapi dengan percaya diri beliau berkata, "Ini toko saya, ini barang dagangan saya." Rasa kepemilikannya kuat.

Begitu pula seharusnya kita. Bukan hanya merasa, tapi memang nyata: kita pemilik dari usaha yang kita jalankan. Kita yang menentukan jam bukanya, cara melayaninya, dan seberapa serius kita menumbuhkannya.

## Syukur lewat ikhtiar

Alhamdulillah, Allah karuniakan kita sehat. Betapa banyak saudara kita yang sedang diuji sakit dan merindukan masa-masa sehat. Karena itu, mari maksimalkan ikhtiar. Bismillah ✊

Usaha ini milik kita. Milik saya. Milik kamu.

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'mitra', 'bisnis', 'published', '2026-05-13T04:30:00+07'),
('kisah-dua-anak-laki-laki-dan-satu-wasiat', 'Kisah Dua Anak Laki-laki dan Satu Wasiat', 'Dua anak menerima wasiat yang sama dari ayah, tapi nasib mereka berbeda karena cara memahaminya.',
$art$Dalam sebuah kajian, Ustadz Luqmanulhakim menceritakan kisah dua anak laki-laki yang menerima wasiat dari almarhum ayahnya:

> "Wahai anak-anakku, jika kalian ingin sukses, jangan lakukan dua hal ini. **Pertama**, jangan pernah kena sinar matahari. **Kedua**, jangan pernah menagih utang."

Beberapa tahun kemudian sang ibu memanggil keduanya. Nasib mereka jauh berbeda.

## Si kakak

Tokonya tutup, rezekinya sulit, banyak urusan terhambat. "Ini karena wasiat Ayah, Bu. Agar tidak kena matahari, aku ke mana-mana naik mobil dan memakai bodyguard, jadi gaya hidupku boros. Agar tidak menagih utang, semua orang yang meminjam kuberi dan tak bisa kutagih."

## Si adik

Tokonya makin besar, usahanya lancar, urusannya dimudahkan. "Ini atas izin Allah dan karena wasiat Ayah. Agar tidak kena matahari, aku membuka toko lebih pagi sebelum matahari terbit dan menutupnya setelah matahari terbenam. Agar tidak menagih utang, aku tidak mudah meminjamkan uang. Kalau ada yang butuh, kuberikan sebagai sedekah atau kuajak bekerja sama (syirkah). Dengan begitu ilmuku berkah dan aku membantu orang lain memperbaiki nafkahnya."

## Pelajaran

Dari nasihat yang sama, jika cara kita memahami dan menanggapinya berbeda, hasilnya pun berbeda. Ilmu, fasilitas, dan arahan yang sama pun bisa menghasilkan nasib yang berbeda. Maka mari belajar menerima arahan guru dengan lapang dada, bertanya bila belum jelas, lalu mengeksekusinya tanpa tapi dan tanpa nanti.

> "Sesungguhnya Allah tidak mengubah keadaan suatu kaum sebelum mereka mengubah keadaan diri mereka sendiri." (QS. Ar-Ra'd: 11)

Semangat berikhtiar di bulan haram Dzulhijjah ini ✊

Salam,
**Akbar & Tila**$art$,
'konsumen', 'kisah', 'published', '2026-06-03T04:30:00+07'),
('belajar-dari-haaland', 'Belajar dari Haaland', 'Dua hikmah dari striker Norwegia Erling Haaland: memanfaatkan ekosistem yang mendukung, dan fokus pada keahlian sendiri.',
$art$Piala Dunia 2026 digelar di tiga negara: Amerika Serikat, Kanada, dan Meksiko. Salah satu peristiwa menarik adalah ketika Norwegia mengalahkan Brasil 2-1 di babak 16 besar, dengan dua gol dicetak **Erling Haaland**. ⚽

Haaland sudah lama jadi bintang dunia, membawa Manchester City menjuarai Liga Inggris dan Liga Champions. Lalu, apa hubungannya dengan usaha kita? Dua hikmahnya:

## 1️⃣ Memanfaatkan ekosistem yang mendukung

Haaland lahir di keluarga atlet. Ayahnya, Alf-Inge Haaland, mantan pesepak bola profesional, dan ibunya, Gry Marita Braut, atlet atletik. Ia tumbuh dalam keluarga yang disiplin dengan etos kerja tinggi, dan dibina sejak kecil.

Begitu pula kita. Lingkungan yang mendukung, entah komunitas, mentor, atau keluarga, adalah rezeki yang tidak boleh disia-siakan. Bersyukur tidak cukup dengan "Alhamdulillah". Kita juga harus memaksimalkan potensi yang ada: rajin belajar, disiplin, dan saling mendoakan.

## 2️⃣ Fokus pada potensi diri

Haaland bukan Messi yang menggiring melewati lima pemain. Ia fokus menjadi **finisher paling mematikan di kotak penalti**, dengan gerak dan posisi yang efisien.

Dalam berusaha pun kita perlu fokus pada cara yang paling nyaman dan sesuai kemampuan. Ada yang kuat di dunia online: sabar menekuni obrolan satu per satu. Ada yang kuat offline: mendatangi orang secara langsung dan menghadapi gugupnya. Ada juga yang menggabungkan keduanya. Yang penting percaya diri pada kemampuan sendiri, tidak membandingkan diri dengan orang lain, dan konsisten memperbaiki proses.

Belajar dari para juara selalu ada hikmahnya. Tapi apalah arti pelajaran kalau tidak dipraktikkan. Ga praktek, ga ngefek 😁

Terus semangat dan saling mendoakan,
**Akbar & Tila**$art$,
'mitra', 'gaya-hidup', 'published', '2026-07-08T04:30:00+07')
on conflict (slug) do nothing;
