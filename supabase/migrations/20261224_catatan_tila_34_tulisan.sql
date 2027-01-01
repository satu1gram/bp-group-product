-- ============================================================
-- Catatan Tila: 34 tulisan Rabu pagi (Akbar & Tila), terbit dengan tanggal asli (backdate).
-- Jalankan di Supabase → SQL Editor. Aman dijalankan ulang (slug yang sudah ada dilewati).
-- Sumber naskah: docs/catatan-tila-siap-publish.md dan docs/catatan-tila-siap-publish-2.md
-- Semua tulisan langsung berstatus 'published'. Ganti ke 'draft' di kolom status bila ingin
-- meninjau dulu di /admin sebelum tayang. Gambar sampul belum ada (bisa ditambah di /admin).
-- ============================================================

alter table public.articles
  add column if not exists category text
  check (category is null or category in ('kisah', 'produk', 'sehat', 'bisnis', 'gaya-hidup'));

insert into public.articles (slug, title, excerpt, content, audience, category, status, published_at)
values
('labbaik-menghadirkan-semangat-baitullah-dalam-bisnis', 'Labbaik: Menghadirkan Semangat Baitullah dalam Bisnis', 'Berangkat haji dan umrah adalah undangan Allah. Pelajaran dari semangat ihram untuk menjaga diri dan fokus dalam berusaha.',
$art$✋ Siapa yang ingin haji dan umrah?
✋ Siapa yang sudah pernah berangkat dan ingin diundang kembali?
✋ Siapa yang ingin memberangkatkan orang-orang tersayang?

Insyaa Allah, yang membaca tulisan ini menjawab: "Saya!" 😍 Pertanyaan berikutnya: **sudahkah kita memantaskan diri memenuhi undangan-Nya?**

> "Labbaik Allahumma labbaik. Labbaika laa syarika laka labbaik. Innal hamda wan ni'mata laka wal mulk, laa syarika lak."
>
> "Ya Allah, aku memenuhi panggilan-Mu. Tidak ada sekutu bagi-Mu. Sesungguhnya pujian, kenikmatan, dan kerajaan hanyalah milik-Mu."

## Undangan, bukan soal mampu

Berangkat ke Tanah Suci adalah undangan Allah dan Rasul-Nya. Allah tidak hanya memberangkatkan mereka yang mampu, tetapi **memampukan mereka yang sungguh-sungguh ingin berangkat**.

## Belajar dari semangat ihram

Bulan Dzulhijjah dekat dengan ibadah haji, dan getarannya terasa sampai ke Tanah Air. Dari haji kita bisa belajar menghadirkan semangat Baitullah dalam pekerjaan dan usaha. Salah satunya semangat **ihram**.

Ihram bukan sekadar berganti pakaian. Saat berihram, seseorang menjaga diri dari perbuatan zalim sekecil apa pun, bahkan memotong ranting pohon.

Dalam berusaha pun kita bisa menghadirkan semangat ini:

- menjaga diri dari menyia-nyiakan waktu luang,
- berhenti membandingkan diri dengan orang lain,
- membuang iri dan sempit hati,
- fokus mengharap pertolongan Allah.

Yakinlah, Allah memberi banyak kepada hamba-Nya yang meminta banyak.

> "Jika Baitullah ada dalam hati, maka Allah mudahkan setiap hajat dalam diri." (Nugie Al Afgani)

Semoga Allah izinkan dan mampukan kita semua segera berangkat ke Baitullah. Aamiin 🤲

Terus semangat dan saling mendoakan,
**Akbar & Tila**$art$,
'konsumen', 'kisah', 'published', '2024-09-25T04:30:00+07'),
('agar-tidak-capek-dan-malu-dalam-berbisnis', 'Agar Tidak Capek dan Malu dalam Berbisnis', 'Menurut Ippho Santosa, pebisnis menghadapi dua risiko: capek dan malu. Tips sederhana menghadapi keduanya.',
$art$Menurut Pak Ippho Santosa, ada dua risiko yang harus dihadapi seorang pebisnis:

**1️⃣ Capek.** Setiap hari harus posting, menawarkan, menindaklanjuti calon pembeli, mencari ide, membuat materi promosi, dan seterusnya.

**2️⃣ Malu.** Setiap hari ada saja yang menolak, menjelekkan, nyinyir, bahkan merendahkan usaha kita.

## Tips agar tidak capek

Bergabunglah dengan komunitas yang punya frekuensi dan tujuan yang sama. Diri kita jadi terpacu untuk terus positif dan produktif.

## Tips agar tidak malu

Berjualan secara online saja. Hehehe 😁 Bisa lewat WhatsApp, Facebook, Instagram, atau yang lain. Tapi walaupun online, tetap pakai ilmu supaya tidak asal-asalan. Kalau berjualan lewat WhatsApp, pelajari ilmunya sampai mahir.

Jadi, siap merasa capek dan malu? Jangan mudah baper. Yang penting terus berusaha dan berdoa.

Salam,
**Akbar & Tila**$art$,
'mitra', 'bisnis', 'published', '2024-10-09T04:30:00+07'),
('infinite-mindset-berbisnis-untuk-jangka-panjang', 'Infinite Mindset: Berbisnis untuk Jangka Panjang', 'Menurut Simon Sinek, bisnis adalah "permainan tanpa batas". Lima sikap (SMILE) untuk pemain jangka panjang.',
$art$Setiap orang punya tantangan masing-masing: dalam keluarga, karier, pergaulan, dan juga dalam menjalankan usaha.

Simon Sinek dalam bukunya *The Infinite Game* menyebut ada dua jenis permainan:

- **Finite game** (permainan terbatas), seperti sepak bola dan basket, ada awal, aturan, dan pemenang.
- **Infinite game** (permainan tanpa batas), di mana pemain berusaha agar permainan terus berjalan dan hari ini lebih baik daripada kemarin.

Kehidupan, karier, dan usaha termasuk infinite game. Karena itu kita butuh **infinite mindset** (pola pikir tanpa batas). Penerapannya di dunia jualan bisa kita ingat lewat **SMILE**:

## 😊 Selalu berpikir jangka panjang
Punya niat dan tujuan yang bermanfaat bukan hanya untuk diri sendiri, tapi juga keluarga, sesama, dan bangsa.

## 😊 Membangun hubungan kuat
Dekat dan nyaman dengan mitra maupun pelanggan, seperti saudara. Saat mereka bertanya, kita cepat menjawab. Saat mereka punya masalah, kita hadir dengan solusi.

## 😊 Jangan hanya menjual, beri nilai tambah
Sampaikan dengan sikap baik dan presentasi yang menyenangkan. Tawarkan program yang membantu, bukan sekadar produk.

## 😊 Lakukan peningkatan diri berkelanjutan (Kaizen)
Bukan soal seberapa besar langkahnya. Hari ini harus ada kemajuan, walau hanya 1%.

## 😊 Etika dan integritas
Rasulullah ﷺ dikenal jujur hingga digelari **Al-Amin**. Kita pun meneladaninya: jujur, menjaga mutu, dan melayani dari hati ke hati.

Mari terus memperbaiki diri dan ikhtiar setiap hari. Bismillah.

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'mitra', 'bisnis', 'published', '2024-10-16T04:30:00+07'),
('azzam-tekad-yang-membuat-kita-terus-bergerak', 'Azzam: Tekad yang Membuat Kita Terus Bergerak', 'Impian pasti diuji. Allah memberi dua kunci menghadapinya: sabar dan takwa. Itulah azzam, tekad yang kuat.',
$art$Namanya impian, pasti ingin diwujudkan. Tapi sering kali ujian datang menantang. Lupa, kurang semangat, bahkan ingin berhenti. Huhuhu... jangan sampai ya!

Karena itu **membuat rencana** dan menuliskannya penting. Perencanaan menjaga kita lebih disiplin mewujudkan impian.

## Ujian itu pasti ada

> "Kamu pasti akan diuji dengan hartamu dan dirimu. Dan pasti kamu akan mendengar banyak hal yang menyakitkan hati dari orang-orang yang diberi Kitab sebelum kamu dan dari orang-orang musyrik. Jika kamu bersabar dan bertakwa, maka sesungguhnya yang demikian itu termasuk urusan yang patut diutamakan." (QS. Ali Imran: 186)

Ayat ini sekaligus memberi **dua solusi** menghadapi ujian:

- ✅ Sabar
- ✅ Takwa

Sabar dan takwa inilah yang kita jadikan **azzam**: tekad atau motivasi kuat yang membuat kita terus bergerak.

Orang yang azzamnya kuat tidak berhenti ketika ditantang. Tidak berhenti ketika dihina atau direndahkan. Fisiknya mungkin letih, tetapi hatinya tidak cepat lelah.

## Doa yang diajarkan Rasulullah ﷺ

> اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْهَمِّ وَالْحَزَنِ، وَأَعُوذُ بِكَ مِنَ الْعَجْزِ وَالْكَسَلِ، وَأَعُوذُ بِكَ مِنَ الْجُبْنِ وَالْبُخْلِ، وَأَعُوذُ بِكَ مِنْ غَلَبَةِ الدَّيْنِ وَقَهْرِ الرِّجَالِ
>
> "Ya Allah, aku berlindung kepada-Mu dari gelisah dan sedih, dari lemah dan malas, dari pengecut dan kikir, dan dari lilitan utang serta kesewenang-wenangan manusia."

Aamiin Yaa Mujiibas Saa'iliin 🤲

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'konsumen', 'kisah', 'published', '2024-10-23T04:30:00+07'),
('5-tips-mengatur-waktu-bisnis-di-tengah-kesibukan', '5 Tips Mengatur Waktu Bisnis di Tengah Kesibukan', 'Bekerja, mengurus rumah, dan berbisnis sekaligus? Lima tips mengatur waktu agar semuanya tetap produktif.',
$art$Kita semua punya kesibukan: bekerja, mengurus rumah tangga, mengabdi sebagai ASN, dan berbagai amanah lain. Bagaimana mengatur waktu agar usaha dan amanah lain sama-sama berjalan efektif dan produktif? Berikut lima tips 😊

## 1. Buat jadwal pekanan
Jadwal membuat aktivitas terukur dan produktif. Urutkan prioritas dari yang paling mendesak.

## 2. Mulai dari hal-hal kecil
Awali dengan aktivitas sederhana dan tetapkan sasaran kecil yang mudah dicapai.

## 3. Maksimalkan waktu
Fokus mengerjakan satu hal sampai selesai. Manfaatkan waktu istirahat untuk kegiatan usaha yang ringan.

## 4. Bangun tim
Ajak orang lain bergabung, bantu pelanggan naik kelas, dan ajarkan tips sederhana kepada mereka.

## 5. Minimalkan distraksi
Kenali sumber gangguan, misalnya suara bising. Siapkan tempat dan waktu khusus, dan beri tahu keluarga bahwa kita sedang bekerja.

Bismillah, semoga Allah berkahi, mudahkan kita mengatur waktu, dan lapangkan rezekinya. Aamiin 🤲

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'mitra', 'bisnis', 'published', '2024-11-13T04:30:00+07'),
('karies-gigi-kenali-dan-cegah', 'Karies Gigi: Kenali dan Cegah', 'Gigi berlubang bermula dari hal sederhana: gula, plak, dan malas sikat gigi. Kenali tahapannya dan cara mencegahnya, berdasarkan materi drg. Nurus Sa''adah.',
$art$Salah satu materi yang pernah kami dapat dari **drg. Nurus Sa'adah** adalah tentang kesehatan gigi. Kami bagikan ringkasannya 😊

## Apa itu karies?

Karies adalah kerusakan pada susunan gigi yang disebabkan oleh aktivitas kuman di dalam mulut. Jangan dibiarkan: kalau sudah menyerang saraf gigi, dampaknya bisa menjalar.

## Penyebab gigi berlubang

- Makanan dan minuman manis
- Plak yang tidak dibersihkan
- Malas menyikat gigi
- Tidak pernah memeriksakan gigi
- Jarang makan buah dan sayur

Rumus sederhananya:

> Bakteri + gula = asam
> Asam + gigi = kerusakan

## Akibat gigi berlubang

- Bau mulut
- Ngilu yang lama-lama menjadi sakit
- Radang gusi
- Infeksi yang bisa menyebar bila dibiarkan

## Perjalanan karies

1. **Karies email:** masih belum terasa sakit.
2. **Karies dentin:** mulai sensitif.
3. **Karies pulpa:** nyeri berdenyut.
4. **Parah:** gigi berwarna cokelat atau hitam, bisa keluar nanah di akar gigi, dan bakteri sudah mematikan saraf gigi.

## Cara mencegah

- Sikat gigi minimal dua kali sehari, terutama setelah sarapan dan sebelum tidur.
- Kurangi makanan dan minuman manis, terutama menjelang tidur.
- Perbanyak buah dan sayur.
- Periksakan gigi ke dokter gigi secara rutin, kira-kira setiap 6 bulan.

Kalau sudah ngilu, nyeri, atau berlubang, **jangan menunda ke dokter gigi**. Penanganan oleh tenaga kesehatan tetap yang utama.

*Artikel ini bersifat edukasi umum dan bukan pengganti pemeriksaan atau saran dokter.*

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'konsumen', 'sehat', 'published', '2024-12-04T04:30:00+07'),
('ketika-calon-pembeli-batal', 'Ketika Calon Pembeli Batal', 'Sudah deal tapi batal beli? Empat sikap dari Pak Ippho Santosa untuk menghadapi calon pembeli yang tidak jadi membeli, lengkap dengan hadits tentang lapang hati dalam berdagang.',
$art$Siapa pun penjualnya pasti ingin dagangannya laku. Tapi siapa pun juga pernah merasakan penolakan: sudah berikhtiar tapi belum ada yang beli, atau calon pembeli yang sudah deal lalu tiba-tiba batal. Hehehe 😄

Bagaimana menghadapinya? Ini tips dari Pak Ippho Santosa:

- ✅ Mental berlimpah
- ✅ Konsumen berhak batal
- ✅ Mengikhlaskan = mendatangkan
- ✅ Rasulullah SAW menyukai orang yang lapang dalam jual beli

## Ketika mental kita diuji

Saat ada calon pembeli yang tertarik, kita memberi informasi sejelas-jelasnya. Ada yang tanpa banyak tanya langsung membeli, Alhamdulillah. Ada juga yang bertanya macam-macam, lalu ujung-ujungnya tidak jadi. Di sinilah mental kita diuji.

Pedagang yang tangguh punya **mental berkelimpahan**, terutama saat menghadapi penolakan.

## Pembeli berhak batal

Kita memahami bahwa pembeli berhak membatalkan. Yang menghadirkan pembeli dan yang membatalkannya adalah Allah SWT. Ketika kita mengikhlaskan, Insyaa Allah Allah datangkan pengganti yang lebih baik.

Rasulullah SAW pun mendoakan para pedagang yang lapang hati.

Dari Jabir bin 'Abdillah ra, Rasulullah ﷺ bersabda:

> رَحِمَ اللَّهُ رَجُلاً سَمْحًا إِذَا بَاعَ وَإِذَا اشْتَرَى وَإِذَا اقْتَضَى
>
> "Semoga Allah merahmati seseorang yang bersikap mudah (lapang hati) ketika menjual, ketika membeli, dan ketika menagih haknya." (HR. Bukhari no. 2076)

Sungguh hebat mereka yang memilih menjadi pengusaha, karena menjalaninya tidak boleh gampang baper. Kalau sabar dan ikhlasnya sungguh-sungguh, Insyaa Allah pahala dan keberkahannya berlimpah 😊

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'mitra', 'bisnis', 'published', '2024-12-11T04:30:00+07'),
('service-after-sales-4-kabar-yang-membuat-pembeli-nyaman', 'Service After Sales: 4 Kabar yang Membuat Pembeli Nyaman', 'Layanan purnajual membuat pembeli percaya dan kembali lagi. Empat hal sederhana yang bisa langsung dipraktikkan.',
$art$*Service after sales* atau layanan purnajual adalah layanan yang kita berikan kepada pembeli **setelah** mereka membeli. Empat kabar berikut Insyaa Allah membuat pembeli nyaman dan percaya. Coba yuk! 😊

## 1. Beri kabar pengiriman (resi)
Sebelum pembeli menanyakan, kitalah yang lebih dulu mengirim resi sebagai bukti paket sudah dikirim. Pembeli tenang, dan kita tampak sebagai penjual yang amanah.

## 2. Tanyakan apakah paket sudah sampai
Terlihat sepele, tapi penting untuk memastikan tidak ada masalah di perjalanan. Kami pernah mengalami paket yang nyasar ke kota lain. Kami kirim ulang, plus bonus kecil karena paketnya lama sampai 😁

## 3. Tanyakan kondisi paket
Pastikan isinya utuh dan sesuai untuk meminimalkan komplain. Kalau ada komplain, layani dengan baik.

## 4. Tanyakan apakah sudah dipakai
Dampingi cara pemakaiannya, tanyakan pengalaman pembeli, dan ingatkan untuk memakainya sesuai aturan pakai di kemasan. Jangan hubungi pelanggan hanya saat ada promo. Beberapa pekan kemudian tetap sapa lewat komentar status, tips sehat umum, atau ebook, agar hubungan terasa hangat.

Sudah melakukan empat hal ini? Yuk action dan istiqomahkan 😊

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'mitra', 'bisnis', 'published', '2025-01-22T04:30:00+07'),
('strong-why-alasan-kuat-untuk-terus-bergerak', 'Strong Why: Alasan Kuat untuk Terus Bergerak', 'Orang berprestasi punya kebiasaan istimewa dan alasan kuat untuk bergerak. Tidak ada orang malas, yang ada hanya orang yang belum menemukan "strong why".',
$art$> "Kita yang sekarang bisa meraih lebih dari apa yang sudah kita capai sebelumnya."

Itu salah satu pesan **dr. Gamal Albinsaid**, dokter dan sociopreneur, dalam sebuah forum. Menurutnya, kalau target kita tinggi, kebiasaan pun berubah. Beliau mengaku setiap hari bangun pukul 02.00 dan menyempatkan olahraga.

Setiap tokoh berprestasi pasti punya kebiasaan istimewa yang berbeda dari kebanyakan orang. Elon Musk bahkan berkata, *"It's not just work hard, but work very hard."*

## Berani tidak nyaman

Lebih baik kita lelah dalam kedisiplinan daripada menderita dalam kegagalan. Kita tidak bisa hanya mengandalkan motivasi. Kita juga harus mau merasakan **ketidaknyamanan** dalam berjuang.

Banyak orang memandang mereka yang sukses dengan, "Enak ya, pintar. Enak ya, kaya." Padahal di balik kesuksesan ada kegagalan, pengorbanan, dan air mata.

Kalau mereka bisa, Insyaa Allah kita juga bisa. Saat orang lain beribadah wajib saja, kita tambah dengan yang sunnah. Saat orang lain berikhtiar sekadarnya, kita berikhtiar di atas rata-rata.

Bismillah, mari bergerak melebihi rutinitas sebelumnya. Percayalah, **tidak ada orang malas**. Yang ada hanyalah mereka yang belum menemukan *strong why*, alasan kuat mengapa harus bergerak melebihi kebiasaannya.

Let's fight! ✊
**Akbar & Tila**$art$,
'konsumen', 'kisah', 'published', '2025-01-29T04:30:00+07'),
('syaban-bulan-persiapan-menyambut-ramadhan', 'Sya''ban, Bulan Persiapan Menyambut Ramadhan', 'Seperti menyambut tamu agung, Ramadhan perlu dipersiapkan. Sya''ban adalah waktunya menyiapkan hati, ibadah, dan rencana.',
$art$> اللَّهُمَّ بَارِكْ لَنَا فِي رَجَبٍ وَشَعْبَانَ وَبَلِّغْنَا رَمَضَانَ
>
> "Ya Allah, berkahilah kami di bulan Rajab dan Sya'ban, dan sampaikanlah kami pada bulan Ramadhan." (diriwayatkan Ahmad; sebagian ulama menilai sanadnya lemah, namun doanya baik diamalkan)

Tak terasa kita sudah memasuki Sya'ban. Sebulan lagi, Insyaa Allah, kita bertemu Ramadhan. Semoga kita dan keluarga sehat wal afiat dan dipertemukan dengan bulan mulia ini. Aamiin.

## Seperti rumah yang akan kedatangan tamu

Kalau rumah akan kedatangan tamu, kita bersih-bersih, menyiapkan makanan dan minuman, bahkan kamar jika tamu menginap. Begitu pula menyambut Ramadhan, tamu agung. Di Sya'ban kita maksimalkan persiapan. Nabi ﷺ dan para sahabat memberi teladan dengan memperbanyak salat dan puasa sunnah, membaca Al-Qur'an, dan berbagai kebaikan lain.

## Persiapan untuk keluarga dan usaha

Kita pun bisa menyiapkan hal-hal praktis dari sekarang: rencana sedekah dan berbagi takjil, persiapan Syawal, mudik, kue dan baju untuk membahagiakan orang tua dan anak-anak, hingga merapikan rumah.

"Lho, puasa saja belum kok sudah bahas lebaran?" Justru itu. Dengan persiapan lebih awal, di bulan Ramadhan kita bisa lebih maksimal "memanen": panen pahala, panen kebaikan. Insyaa Allah semua bernilai ibadah.

> "Rajab adalah bulan menanam, Sya'ban bulan menyiram, dan Ramadhan bulan memanen. Setiap orang memanen apa yang ia tanam. Barangsiapa menyia-nyiakan tanamannya akan merugi di waktu panen." (ungkapan ulama salaf)

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'konsumen', 'kisah', 'published', '2025-02-05T04:30:00+07'),
('ilmu-kucing-pelajaran-dari-gigihnya-mendekati', 'Ilmu Kucing: Pelajaran dari Gigihnya Mendekati', 'Menawarkan produk sering harus berulang kali. Kisah kegigihan kucing dan dua cerita nyata tentang kesabaran menunggu "ya".',
$art$Kucing (*Felis catus*) salah satu hewan terpopuler di dunia, dan sifatnya unik. Di musim kawin, kucing jantan berusaha keras mendekati kucing betina. Meooow! Kitanya yang sering kaget mendengar "pertengkarannya". Kejar-kejaran, barang-barang jatuh, gdubrak! Si betina bertahan. Tetapi atas kehendak Allah, tidak lama kemudian terdengar suara anak-anak kucing yang mungil 😸

## Begitu pula dalam berusaha

Sering kali kita harus menawarkan produk atau program berulang kali kepada calon pembeli. Kadang sekali tawar langsung jadi. Tapi **ilmu kucing** ini perlu juga kita lakukan:

- Ada seseorang di daftar kontak kami yang baru merespons di 2024 setelah kami ajak berkenalan sejak 2022, setiap bulan. Selama itu hanya dibaca saja (dua centang biru).
- Ada kenalan akrab yang kami tawari sejak awal berjualan. Setiap promo selalu kami kabari, setiap hari ia melihat status kami. Alhamdulillah Allah lembutkan hatinya untuk bilang "ya" setelah sekian purnama.

Inilah ikhtiar para pengusaha. Dengan niat baik, hati lapang, cara yang halal dan *thayyib*, serta ikhtiar langit dan bumi yang sungguh-sungguh, Insyaa Allah semua lelah bernilai pahala.

> *Marketing is saying one thing 100 times, not saying 100 things once.*

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'mitra', 'bisnis', 'published', '2025-02-19T04:30:00+07'),
('perisai-langit-amalan-yang-melapangkan-rezeki', 'Perisai Langit: Amalan yang Melapangkan Rezeki', 'Pak Ippho menyebutnya "Perisai Langit": lima kelompok amal yang menjadi wasilah dilapangkannya rezeki.',
$art$Siapa pun ingin merasakan keajaiban rezeki. **Perisai Langit** adalah amal-amal yang melipatgandakan rezeki, sebagaimana diajarkan Pak Ippho Santosa. Terdiri dari 5 ruas:

1. **Pemberian:** sedekah
2. **Salat:** duha, tahajud, tobat
3. **Sikap:** tawakal, syukur, sabar, berprasangka baik
4. **Perkataan:** zikir, istighfar, salawat
5. **Perbuatan:** berbakti kepada orang tua, menikah, berhaji, berumrah, silaturahmi, ikhtiar, berdagang

## Bolehkah beribadah sambil berharap rezeki?

Pada hakikatnya semua ibadah diniatkan hanya untuk Allah. Namun ibadah punya keutamaan dan manfaat yang dijanjikan-Nya. Jadi tetaplah beribadah karena Allah, sambil berharap manfaat yang Dia janjikan.

Kalau tidak berharap kepada Allah, mau berharap kepada siapa? Sebaik-baik berharap adalah kepada-Nya, dan seburuk-buruk berharap adalah kepada manusia. Semoga Allah mudahkan kita istiqomah menjalankan Perisai Langit.

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'konsumen', 'kisah', 'published', '2025-02-26T04:30:00+07'),
('simplicity-belajar-bisnis-lewat-singkatan', 'Simplicity: Belajar Bisnis Lewat Singkatan', 'Ilmu yang banyak jadi mudah diingat lewat singkatan. Kenalan dengan 3A, 5S, MEMOMAMAMU, MKF, 3M, dan LOPS, rumus sederhana yang kami pakai setiap hari.',
$art$Sudah kenal berbagai rumus dan singkatan di komunitas kami? Ilmunya berlimpah, tapi memahaminya tidak rumit karena para guru menyederhanakannya lewat singkatan. Inilah yang kami sebut **simplicity**.

Seperti nama suami saya, **Salinov**, yang merupakan singkatan nama kedua orang tuanya. Kalau pertama kali mendengar, orang mengira beliau orang Rusia 🤭 Ada juga yang mengartikan "Sabtu Lima November", padahal bukan itu tanggal lahirnya 🤭

Singkatan membuat hal besar jadi lebih sederhana, dan lebih menarik. Tapi ingat, yang terpenting praktiknya, bukan teorinya.

## Apa yang kita prioritaskan? **3A**

- Allah dan Rasul
- Anak dan Keluarga
- Amal Jariyah

## Apa tujuan kita? **5S**

- Sehat
- Saleh
- Sakinah
- Sukses
- Sejahtera

## Apa kelebihan usaha ini? **MEMOMAMAMU**

- **Me**ntor: ada mentor berpengalaman yang telaten mendampingi setiap hari.
- **Mo**dal: terjangkau. Paket mitra terkecil mulai sekitar Rp2,1 juta (10 botol).
- **Ma**rgin: ada selisih antara harga modal dan harga jual. Kisaran Rp55.000 sampai Rp90.000 per botol tergantung paket (contoh hitungan, bukan jaminan penghasilan).
- **Ma**nfaat: produknya dibutuhkan banyak orang untuk menjaga kesehatan sehari-hari.
- **Mu**tu: terdaftar di BPOM dan bersertifikat halal. Lihat nomor izinnya dan cek sendiri di cekbpom.pom.go.id.

## Bagaimana cara sukses? **MKF**

- **M**ass: menawarkan ke banyak orang.
- **K**nowledge: rajin belajar dan ikut pembinaan.
- **F**ocus: fokus, hati dan hari-hari kita di sini.

## Bagaimana cara menjual? **3M**

- **M**emakai
- **M**enceritakan
- **M**enawarkan

Plus **SCBD**: *Sodori Cerita Baru Dagang*.

## Bagaimana memimpin mitra dan tim? **LOPS**

*Let's Other People Shine*, yaitu menyukseskan orang lain. Membina mitra sepenuh hati. Kalau mitra sukses dan tercapai impiannya, kita pun ikut tumbuh.

Tidak perlu dihafalkan. Lebih penting dipraktikkan. Bismillah, istiqomah beraksi! ✊

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'mitra', 'bisnis', 'published', '2025-04-16T04:30:00+07'),
('flywheel-marketing-jualan-yang-terus-berputar', 'Flywheel Marketing: Jualan yang Terus Berputar', 'Jualan bukan "tawar, beli, selesai". Dengan konsep flywheel, pelanggan puas bisa kembali membeli dan merekomendasikan.',
$art$Bisnis erat kaitannya dengan pemasaran. Kalau produk sudah berkualitas dan kemasannya baik, tinggal memasarkannya. Tapi memasarkan tidak berhenti di "tawarkan, beli, kirim barang".

## Funnel vs flywheel

**Funnel (corong):** air mengalir dari bagian luas ke bagian sempit lalu tertampung di bawah, tidak kembali ke atas. Pembeli selesai, hubungan selesai.

**Flywheel (roda gila):** pemasaran seperti roda yang terus berputar. Setelah pembelian, interaksi tetap berjalan.

## Siklus flywheel

1. **Awareness:** orang tahu dan tertarik
2. **Trust:** muncul rasa percaya
3. **Buy:** terjadi pembelian
4. **Repeat:** mereka membeli lagi
5. **Refer:** mereka merekomendasikan ke orang lain
6. Kembali ke nomor 1, kini dari rekomendasi mereka

Semakin banyak yang tahu, semakin besar roda berputar.

## Praktiknya langkah demi langkah

1. Tawarkan seperti biasa.
2. Setelah pembeli setuju, kirim paketnya.
3. Kirim resi dan beri tahu paket sudah dikirim.
4. H+1 atau H+2, tanyakan apakah paket sudah tiba.
5. Jelaskan cara pemakaian sesuai aturan pakai di kemasan.
6. Beberapa hari kemudian, tanyakan pengalamannya. Kalau belum dipakai, ingatkan dengan ramah, sayang kalau sudah dibeli tapi tidak dipakai 🙈
7. Pekan-pekan berikutnya, tetap jalin interaksi: komen status, bagikan artikel bermanfaat, kirim doa.
8. Sekitar sebulan kemudian, sapa lagi dan kabari penawaran yang relevan.

Momentum itu penting. Begitu pembeli baru bergabung atau memesan, langsung beri tahu cara pakainya dan dampingi terus. Kalau baru ditanya sebulan kemudian, itu sudah basi.

Apa yang kita tanam, baik atau tidak, akan berpengaruh pada usaha kita. Layani dengan sebaik-baiknya, jangan sekadarnya.

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'mitra', 'bisnis', 'published', '2025-06-18T04:30:00+07'),
('sholawat-tibbil-qulub-mengenal-maknanya', 'Sholawat Tibbil Qulub: Mengenal Maknanya', 'Dari lantunan anak kami di rumah, kami mengenal Sholawat Tibbil Qulub. Teks, arti, dan keutamaan bersalawat.',
$art$Beberapa waktu ini putra kedua kami, Mas Omar, senang sekali bersenandung salawat. "Salawat apa, Mas?" tanya saya. "Itu yang sering dibaca Pak Ustadz di HP Ibuk. Kalau habis azan juga ada."

Saya penasaran, saya simak pelan-pelan, lalu saya cari di internet. "Oalaah, yang ini?" Saya tunjukkan hasilnya. "Iyaa," katanya, lalu bersalawat lagi sebisanya. Kami simak bersama kalimat dan artinya, dan kini salawat itu menjadi salah satu favorit di rumah.

## Sholawat Tibbil Qulub

> اَللّٰهُمَّ صَلِّ عَلٰى سَيِّدِنَا مُحَمَّدٍ طِبِّ الْقُلُوْبِ وَدَوَائِهَا، وَعَافِيَةِ الْاَبْدَانِ وَشِفَائِهَا، وَنُوْرِ الْاَبْصَارِ وَضِيَائِهَا، وَعَلٰى اٰلِهِ وَصَحْبِهِ وَسَلِّمْ
>
> *Allahumma shalli 'ala sayyidina Muhammadin, thibbil qulubi wa dawa-iha, wa 'afiyatil abdani wa syifa-iha, wa nuril abshari wa dhiya-iha, wa 'ala alihi wa shahbihi wa sallim.*

**Artinya:** Ya Allah, limpahkan rahmat kepada junjungan kami Nabi Muhammad, sang penawar hati dan obatnya, pemberi kesehatan badan dan kesembuhannya, cahaya mata dan sinarnya, juga kepada keluarga dan sahabat beliau, serta berikanlah keselamatan.

## Keutamaan bersalawat

Bersalawat berarti menjalankan perintah Allah dan Rasul-Nya. Para ulama menyebut keutamaannya antara lain menggugurkan dosa, memudahkan urusan, dan tercapainya hajat. Ada banyak ragam salawat: Salawat Ibrahimiyah, Salawat Jibril, Salawat Nariyah, dan lainnya, termasuk Tibbil Qulub yang dikenal sebagai salawat penawar hati.

Sebagian ulama meyakini salawat ini wasilah ketenangan lahir dan batin. Kami meyakininya sebagai doa dan harapan kepada Allah. Ia bukan pengganti pemeriksaan atau pengobatan dari tenaga kesehatan.

Salawat bisa kita lafazkan sepanjang aktivitas: saat bekerja, membaca, menyimak pengajian, atau saat berjalan. Semoga hati makin lapang. Sudah berapa kali bersalawat pagi ini? 🤗

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'konsumen', 'kisah', 'published', '2025-06-25T04:30:00+07'),
('rezeki-berkah-bertemu-di-dunia-bersama-di-akhirat', 'Rezeki Berkah: Bertemu di Dunia, Bersama di Akhirat', 'Berkah artinya kebaikan yang terus bertambah. Empat golongan manusia dalam Al-Qur''an dan pesan agar kita menjadi saudara di dunia dan akhirat.',
$art$## Apa itu berkah?

Berkah berarti **kebaikan yang bertambah**, baik jumlah maupun mutunya.

## Empat golongan manusia

🍉 **Bertemu di dunia, terpisah di akhirat.** Orang-orang kafir yang menebus dirinya dengan keluarga sendiri di akhirat (QS. Al-Ma'arij: 11-14).

🍉 **Tidak bertemu di dunia, berjumpa di akhirat.** Orang beriman yang bertemu para nabi, orang-orang yang benar, dan para syuhada, teman yang sebaik-baiknya (QS. An-Nisa: 69).

🍉 **Bertemu di dunia, bermusuhan di akhirat.** Orang yang berfoya-foya di dunia tanpa saling mengingatkan beramal saleh, lalu saling menyalahkan di akhirat (QS. Az-Zukhruf: 67).

🍉 **Bertemu di dunia, bersama di akhirat.** Orang yang saling mengingatkan dalam kebaikan dan amal saleh (QS. At-Thur: 21).

Semoga kita termasuk golongan kedua atau keempat.

## Berkah itu lebih dari angka penghasilan

Sebuah komunitas atau usaha disebut berkah bila banyak kebaikan didapat dan terus bertambah. Bukan hanya jumlah penghasilan, tetapi juga **kedekatan kepada Allah, adab, perilaku, dan interaksi yang lebih baik** kepada sesama.

> Dari Abu Sa'id Al-Khudri RA, Rasulullah ﷺ bersabda: "Pedagang yang jujur dan terpercaya akan bersama para nabi, orang-orang yang benar, dan para syuhada." (HR. Tirmidzi)

Dari hasil usaha, semoga ada bagian untuk memuliakan orang tua, menanggung anak yatim, mendukung guru ngaji di pelosok, dan membantu saudara yang kesusahan seperti di Palestina.

> Dari Abu Hurairah RA, Nabi ﷺ bersabda tentang tujuh golongan yang dinaungi Allah pada hari tiada naungan selain naungan-Nya, di antaranya "seseorang yang bersedekah lalu menyembunyikannya hingga tangan kirinya tidak tahu apa yang diberikan tangan kanannya" dan "dua orang yang saling mencintai karena Allah." (HR. Bukhari dan Muslim)

Semoga kita menjadi saudara di dunia, dan saudara juga di Jannah-Nya. Aamiin 🤲

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'konsumen', 'kisah', 'published', '2025-07-16T04:30:00+07'),
('ketika-down-begini-cara-bangkit', 'Ketika Down, Begini Cara Bangkit', 'Merasa down itu manusiawi. Tiga tips dari Ustadz Hilman Fauzi untuk bangkit: banyak bersyukur, tidak membandingkan hidup, dan fokus pada kelebihan.',
$art$Pernahkah kita merasa down, turun semangat, dan tidak percaya diri, ketika menjalani hidup atau berbagai ikhtiar? Yap, begitulah manusia.

> وَخُلِقَ الْإِنْسَانُ ضَعِيفًا
>
> "Dan manusia diciptakan (bersifat) lemah." (QS. An-Nisa: 28)

> اِنَّ الْاِنْسَانَ خُلِقَ هَلُوْعًا
>
> "Sesungguhnya manusia diciptakan dengan sifat keluh kesah lagi kikir." (QS. Al-Ma'arij: 19)

Merasa down itu sangat manusiawi. Tapi kita tidak boleh terus-terusan begitu. Banyak yang membutuhkan semangat kita, menunggu manfaat dari kita, dan menanti kesuksesan kita.

Bagaimana cara bangkit saat aura negatif datang? Ini tips dari **Ustadz Hilman Fauzi**.

## 1. Banyak bersyukur

Bukankah Allah SWT menyayangi kita lebih dari siapa pun, dan mengetahui apa yang terbaik untuk kita? Inilah yang pertama kali perlu kita lakukan: mengingat nikmat-nikmat yang Allah karuniakan, dan memperbanyak syukur. Kalau perlu, bacalah kisah atau lihatlah kondisi saudara-saudara kita yang sedang diuji luar biasa, seperti di Palestina.

> لَئِنْ شَكَرْتُمْ لَأَزِيدَنَّكُمْ ۖ وَلَئِنْ كَفَرْتُمْ إِنَّ عَذَابِي لَشَدِيدٌ
>
> "Sungguh, jika kamu bersyukur, niscaya Aku akan menambah (nikmat) kepadamu, tetapi jika kamu mengingkari (nikmat-Ku), maka pasti azab-Ku sangat berat." (QS. Ibrahim: 7)

## 2. Jangan membandingkan hidup dengan orang lain

Belum tentu yang pas di orang lain pas pula di kita. Seorang guru pernah berpesan, "Janganlah mengukur kakimu dengan ukuran sepatu orang lain." Maknanya, jangan membandingkan apa yang Allah anugerahkan kepada kita dengan apa yang Allah anugerahkan kepada orang lain.

## 3. Fokus pada kelebihan, bukan kekurangan

> لَقَدْ خَلَقْنَا الْإِنْسَانَ فِي أَحْسَنِ تَقْوِيمٍ
>
> "Sungguh, Kami telah menciptakan manusia dalam bentuk yang sebaik-baiknya." (QS. At-Tin: 4)

Kita punya kekurangan, iya. Tapi Allah juga menitipkan banyak kelebihan. Fokuslah pada apa yang terbaik darimu, jangan terus melihat yang terburuk dari dirimu.

Dan jangan berhenti menjadi orang baik. Karena kebaikan itu yang kelak mendatangkan kebaikan-kebaikan lainnya, Insyaa Allah.

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'konsumen', 'kisah', 'published', '2025-07-30T04:30:00+07'),
('berani-evaluasi-berani-berubah-lebih-baik', 'Berani Evaluasi, Berani Berubah Lebih Baik', 'Kisah di balik lagu Baby Shark mengajarkan tiga tahap perubahan Kurt Lewin: unfreeze, change, refreeze.',
$art$> *Baby shark, doo doo doo doo doo...*

Sejak dirilis di YouTube pada Juni 2016 oleh Pinkfong, video *Baby Shark Dance* telah ditonton miliaran kali. Ia menjadi merek hiburan global yang disukai anak-anak di berbagai belahan dunia.

Kesuksesannya tidak instan. Perusahaan asal Korea Selatan itu awalnya membuat aplikasi edukasi anak yang hanya bisa dipakai mereka yang mengunduhnya. Setelah meneliti, mereka menemukan bahwa anak-anak lebih suka membuka YouTube. Lahirlah lagu dan video dengan keluarga hiu dan gerakan khas yang menarik.

## Tiga tahap perubahan (Kurt Lewin)

**1. Unfreeze (mencairkan).** Es batu harus dicairkan dulu jika ingin berubah bentuk. Begitu pula kebiasaan lama yang membuat kita buntu.
*Contoh: Pinkfong membuat aplikasi terbatas.*

**2. Change (mengubah).** Menerapkan cara baru, seperti air hasil cairan es dimasukkan ke wadah baru.
*Contoh: beralih ke video YouTube dengan lagu dan gerakan yang catchy.*

**3. Refreeze (mengokohkan).** Setelah cara baru terbukti berhasil, jadikan kebiasaan, seperti air di wadah baru dibekukan kembali.
*Contoh: video itu sukses besar dan menjadi pola yang terus dijalankan.*

## Cara menerapkannya sehari-hari

1. **Berani melepaskan pola lama.** Evaluasi setiap hari: apa yang sudah baik hari ini? Apa yang belum?
   *Misal: kalau saya menunda-nunda pekerjaan pagi, saya ubah jadwalnya.*
2. **Lakukan inovasi dan aksi nyata.** Coba cara baru yang kecil dulu.
3. **Evaluasi lagi.** Apa hasilnya? Apa yang perlu disesuaikan?
4. **Jadikan perubahan itu budaya baru** dan lakukan konsisten.

Kalau pola lama buntu, coba pola baru. Kalau pola baru berhasil, lakukan terus secara konsisten. Yang konsisten itulah yang terlihat hasilnya, Insyaa Allah.

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'mitra', 'bisnis', 'published', '2025-09-17T04:30:00+07'),
('tawakal-pembuka-semua-ikhtiar', 'Tawakal: Pembuka Semua Ikhtiar', 'Tawakal bukan pilihan terakhir setelah lelah berusaha, melainkan pembuka setiap ikhtiar. Doa yang diajarkan Rasulullah ﷺ saat keluar rumah.',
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
'mitra', 'gaya-hidup', 'published', '2026-07-08T04:30:00+07'),
('belajar-dari-lamine-yamal', 'Belajar dari Lamine Yamal', 'Dari pemain muda Spanyol Lamine Yamal kita belajar bahwa keberhasilan lahir dari kerja keras, disiplin, dan bangkit dari tantangan.',
$art$Masih dalam suasana Piala Dunia 2026, setelah Haaland, kali ini kita belajar dari **Lamine Yamal**, salah satu pesepak bola muda terbaik dunia. Dua hari lalu ia mengantar Spanyol menjuarai Piala Dunia setelah mengalahkan Argentina di final. 🏆

Ia jadi sorotan dunia karena prestasi di usia muda: performa konsisten, cepat, lincah, bisa memakai kedua kaki, dan penyelesaian akhirnya matang.

## Perjalanan yang tidak instan

Jalan menuju level tertinggi tidak instan. Ia tumbuh dengan keterbatasan dan berlatih sangat serius. Sejak muda ia bermain bersama pemain yang lebih senior dan bekerja keras membuktikan diri.

Hikmahnya, keberhasilan lahir dari **mendahulukan Allah, disiplin, kerja keras, dan kemauan untuk terus berkembang**, bahkan di kondisi yang menantang.

## Untuk kita yang berusaha dari rumah

Setiap usaha pasti menguras pikiran, hati, dan fisik. Kalau jatuh, bangun lagi. Jatuh, bangun lagi. Insyaa Allah tempaan ini mendewasakan mental dan mengasah jam terbang.

Jangan putus asa, pertolongan Allah sangat dekat. Selama kita punya pola pikir bertumbuh, lapang dada menerima evaluasi dan koreksi, serta mau memperbaiki diri, siapa pun kita bisa bangkit dan menjadi juara.

Apa pun badai yang menghadang, jangan turun dari kapal. Jadikan keterbatasan sebagai kelebihan untuk terus bertumbuh. Insyaa Allah kita pun bisa jadi **juara** ✊🏆

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'mitra', 'gaya-hidup', 'published', '2026-07-22T04:30:00+07'),
('produktif-itu-bukan-sibuk', 'Produktif Itu Bukan Sibuk', 'Produktif berarti menghasilkan sesuatu yang bernilai, bukan sibuk sepanjang hari. Lima cara dan enam langkah memulainya.',
$art$Kita ingin menjadi pribadi produktif, tetapi sering terbentur berbagai tantangan sehingga hari belum termanfaatkan sebaik mungkin.

## Apa itu produktif?

- Tujuan hidup jelas
- Menggunakan waktu dengan bijak
- Terus belajar dan berkembang
- Bermanfaat bagi keluarga dan orang lain
- Seimbang antara karier dan keluarga

**Produktif bukan berarti sibuk sepanjang hari, tetapi menghasilkan sesuatu yang bernilai.**

## 5 cara agar produktif

1. **Bangun dengan tujuan jelas.** Mulai hari dengan target yang jelas.
2. **Atur prioritas.** Kerjakan yang penting terlebih dahulu.
3. **Terus belajar.** Ikuti pembinaan atau kajian yang bermanfaat.
4. **Jaga kesehatan.** Makan dan minum yang sehat, kurangi gula, dan olahraga rutin.
5. **Konsisten.** Kebiasaan kecil yang dilakukan terus lebih berdampak daripada semangat sesaat.

## Mengapa pribadi produktif lebih bahagia?

- 🤍 Tidak membanding-bandingkan hidup dengan orang lain
- 🪴 Berdamai dengan diri sendiri
- 🤲 Bersyukur sepenuh hati
- 🤝 Menjalin hubungan baik dengan keluarga
- 📈 Sibuk dengan hal-hal yang bermanfaat

## Mulai dari sekarang

1. Berkomitmen menjadi pribadi yang produktif ✊
2. Menulis impian yang jelas, terutama yang terdekat ✍️
3. Siap berkembang, meninggalkan diri yang dulu belum produktif 🚀
4. Mengelola waktu dengan baik. Mencentang to-do list setiap hari sangat membantu ✅
5. Menjaga kesehatan fisik dan mental, jangan diremehkan 🥗
6. Terus bertumbuh dan bermanfaat 📲

Pribadi yang produktif menginspirasi keluarga, membangun masa depan, dan menciptakan kebahagiaan bagi dirinya dan orang-orang di sekitarnya. Yuk, lebih produktif!

Semangat, konsisten, dan saling mendoakan ya 🤗
**Akbar & Tila**$art$,
'konsumen', 'gaya-hidup', 'published', '2026-07-29T04:30:00+07'),
('ikhtiar-menebus-dosa', 'Ikhtiar Menebus Dosa', 'Lelah mencari nafkah dengan jujur bisa menjadi jalan terampuninya dosa. Daftar ikhtiar "langit" dan "bumi" yang bisa kita kerjakan setiap hari.',
$art$Alhamdulillah, di komunitas kami para guru dan mentor selalu mengingatkan **3A** sebagai tujuan utama:

- **A**llah dan Rasul-Nya
- **A**nak dan Keluarga
- **A**mal Jariyah

Bisnis yang kami jalankan tidak sekadar memindahkan botol dari satu tangan ke tangan lain. Ada semangat berbakti kepada orang tua, memberikan pendidikan terbaik untuk anak, menebar manfaat, membantu banyak orang, bekerja keras, dan bersedekah, semuanya untuk bekal akhirat.

## Malas bukan pilihan

Para guru kami menegaskan bahwa Islam mencela kemalasan. Rasulullah SAW pun berlindung kepada Allah dari sifat malas.

Dalam sebuah riwayat disebutkan, "Sesungguhnya di antara dosa itu ada dosa yang tidak dapat dihapus oleh salat, puasa, haji, dan umrah, tetapi dapat terhapus oleh kesusahan dalam mencari nafkah." (diriwayatkan Ibnu 'Asakir; sebagian ulama menilai sanadnya lemah)

Menurut penjelasan Al Ustadz Luqmanulhakim, dosa terdiri dari 5 macam:

1. Dosa masa lalu
2. Dosa masa akan datang
3. Dosa diam-diam (aib yang seharusnya ditutupi)
4. Dosa terang-terangan (dipublikasikan dan tidak dipermasalahkan)
5. Dosa yang Allah lebih mengetahui daripada kita

Kalau kita memahami hubungan antara bekerja keras dan terampuninya dosa, Insyaa Allah kita makin semangat berikhtiar. Kita tidak tahu dari ikhtiar yang mana Allah ridho mengampuni. Bisa jadi salah satunya dari kerja keras kita menjalankan usaha dengan jujur.

## Daftar ikhtiar harian

**Ikhtiar langit:**

- ✅ Salat wajib di awal waktu
- ✅ Tahajud
- ✅ Sedekah subuh
- ✅ Mendoakan stok
- ✅ Duha
- ✅ Mendoakan mitra dan pelanggan
- ✅ Minta ridho pasangan dan orang tua
- ✅ Salat sunnah rawatib

**Ikhtiar bumi:**

- ✅ Memasang dan mengomentari status
- ✅ Menambah kontak baru
- ✅ Silaturahim offline dan online
- ✅ Ikut pembinaan atau kajian bila ada
- ✅ Menawarkan produk dengan sopan
- ✅ Presentasi tatap muka

"Mbak, Mas... kenapa banyak sekali?" Justru ini baru sebagian. Kita sendiri yang bisa menilai ikhtiar apa yang mampu dikerjakan. Kalau Allah anugerahkan waktu dan kesempatan, maksimal saja.

> Untuk urusan dunia yang main-main, kita serius.
> Untuk urusan akhirat yang serius, kita main-main.
> (Al Ustadz Luqmanulhakim)

Astaghfirullah hal'adziim. Semoga Allah menjaga niat baik kita, memudahkan ikhtiar, dan mengampuni dosa-dosa kita. Semoga keluarga besar kita dipersatukan kembali di Jannah-Nya. Aamiin.

"Dan bersegeralah kamu kepada ampunan dari Tuhanmu dan kepada surga yang luasnya seluas langit dan bumi, yang disediakan bagi orang-orang yang bertakwa." (QS. Ali Imran: 133)

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'konsumen', 'kisah', 'published', '2026-08-05T04:30:00+07'),
('mitra-adalah-keluarga', 'Mitra Adalah Keluarga', 'Kenapa kami memilih mendampingi mitra seperti keluarga sendiri, dan apa yang kami pelajari setelah enam bulan awal tanpa satu pun mitra.',
$art$Mitra dan keluarga. "Mitra Keluarga" dong. Hehehe. Ini bukan nama rumah sakit, ya. Ini tentang bagaimana kita menyayangi mitra seperti keluarga sendiri.

## Awalnya hanya ingin usaha sampingan

Dulu, saya dan suami memutuskan bergabung dengan BP karena ingin punya usaha sampingan. Sambil menekuni profesi masing-masing, tambahan penghasilan yang praktis tentu menyenangkan.

Setelah dijalani, Alhamdulillah konsumen banyak dan hasilnya tumbuh. Tetapi selama 6 bulan kami belum punya mitra. Awalnya kami berpikir, punya mitra bukan prioritas. Yang penting bisnis jalan dan menghasilkan. Mengurus bisnis sendiri saja belum stabil, kok malah mengurus bisnis orang lain juga.

Seiring waktu, kami makin paham kenapa para mentor mengarahkan kita untuk punya mitra, bahkan berusaha menyukseskan mereka.

## Membagikan kebaikan

Rasulullah SAW bersabda, "Sampaikanlah dariku walau hanya satu ayat." (HR. Bukhari no. 3461)

Hadits ini mengajak kita membagikan kebaikan dan ilmu yang kita ketahui kepada orang lain. Di komunitas kami, Alhamdulillah ada fasilitas belajar yang luar biasa: pembinaan penuh, didampingi mentor berpengalaman, praktik yang sangat diperhatikan, dan komunitas yang hangat seperti keluarga.

Kebaikan itu rezeki yang Allah titipkan. Sayang kalau berhenti di kita saja.

Rasulullah SAW juga bersabda, "Jika seseorang meninggal dunia, maka terputuslah amalannya kecuali tiga perkara: sedekah jariyah, ilmu yang bermanfaat, dan doa anak yang saleh." (HR. Muslim)

## Niat yang lebih dalam dari sekadar transaksi

Kita tidak tahu dari amalan yang mana Allah ridho mengampuni dosa-dosa kita. Karena itu kami meniatkan punya mitra bukan hanya sebagai rekan bisnis atau sumber pesanan semata. Lebih dalam dari itu, mendampingi mitra kami niatkan menjadi bekal pulang kepada Allah. Entah dari ucapan kita yang mana, Allah izinkan mitra berubah lebih baik. Entah dari sikap kita yang mana, Allah izinkan mitra punya kebiasaan yang lebih produktif.

Setiap mitra juga bukan individu semata. Beliau punya keluarga yang dibersamai, orang-orang di sekitar yang bisa dipengaruhi, bahkan mitra-mitra lain yang didampingi. Seperti sungai, ilmu, doa, dan perhatian yang kita alirkan akan terus mengalir manfaatnya.

## Dampingi dengan hati

Mari sayangi mitra sebagai keluarga sendiri. Bukan "seperti" keluarga ya, tapi **sebagai** keluarga sendiri. Hamba-hamba Allah yang dititipkan kepada kita tidak datang cuma-cuma. Pasti ada hikmah dan tujuan Allah menghadirkan mereka.

Dampingi dengan hati. Karena apa yang datang dari hati akan sampai pula ke dalam hati.

Untuk Teman-teman yang sedang berjuang memiliki mitra: terus semangat berikhtiar, jangan mengeluh, jangan menyerah. Bisa jadi Allah ingin kita lebih memantaskan diri dulu, agar siap dititipi mitra yang tangguh, mau belajar, dan pandai berjualan. Pantaskan diri dengan menyimak arahan mentor dan leader. Insyaa Allah, Allah hadirkan mitra terbaik yang sesuai dengan karakter dan kemampuan kita.

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'mitra', 'bisnis', 'published', '2026-09-16T04:30:00+07'),
('dream-lima-kunci-mewujudkan-impian-bagian-1', 'DREAM: Lima Kunci Mewujudkan Impian (Bagian 1)', 'Impian bukan mimpi saat tidur, tapi sesuatu yang menuntut kita bergerak. DREAM = Discipline, Routine, Education, Action, Mentality. Bagian 1 membahas tiga yang pertama.',
$art$Setiap orang punya DREAM. Dream di sini bukan mimpi saat kita tidur dan hilang saat bangun. Dream yang dimaksud adalah **impian**, yang justru menuntut kita untuk terus "bangun" dan bergerak memperjuangkannya.

Bagaimana mewujudkannya? Ada 5 caranya:

**DREAM = Discipline, Routine, Education, Action, Mentality**

Pada tulisan ini kita bahas tiga yang pertama.

## 🚀 Discipline (Disiplin)

Orang yang sungguh-sungguh ingin mewujudkan impian, sungguh-sungguh disiplin memanfaatkan waktunya. Tidak ada waktu untuk berleha-leha atau terlalu lama scroll media sosial. Mereka paham: kalau waktu terlewat begitu saja, banyak kesempatan ikut lewat. Calon pembeli yang seharusnya bisa kita sapa, tidak jadi kita sapa karena waktu terbuang.

Memang ada yang harus dikorbankan, yaitu hawa nafsu. Lawan kemalasan, lawan penundaan.

## 🚀 Routine (Rutinitas)

Aktivitas harian menentukan masa depan. Kita sering mendengarnya, tapi praktiknya tidak mudah. Rutin berarti konsisten, dan konsisten berarti istiqomah. Kita harus melawan kebosanan karena sabar mengulang.

Belum ada yang tertarik? Ulangi lagi penawarannya, ulangi lagi. Sudah punya mitra tapi belum tangguh? Ulangi lagi membinanya. Dari setiap pengulangan, Insyaa Allah tidak ada yang sia-sia. Allah Maha Melihat dan Maha Mengetahui. Setiap lelah yang *lillah* pasti dicatat para malaikat dan berbalas berkali-kali lipat.

## 🚀 Education (Belajar)

Untuk mencapai impian, kita tidak bisa hanya mengandalkan pengetahuan dan kemampuan yang itu-itu saja. Setiap orang punya keterbatasan, jadi kitalah yang harus aktif meng-upgrade diri.

Caranya dengan mengikuti pembinaan yang sudah difasilitasi. Sayang sekali kalau fasilitas sebaik itu kita lewatkan. Betapa banyak orang di luar sana yang aksesnya terbatas untuk belajar, ingin punya mentor dan komunitas positif seperti ini.

Kalau sedang turun, sedang jenuh, atau sedang sangat sibuk, justru jangan mundur dan jangan menghilang. Ikut pembinaan bisa menjadi tips menaikkan semangat lagi.

*Dua kunci lainnya, Action dan Mentality, kita bahas di tulisan berikutnya, Insyaa Allah.*

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'mitra', 'bisnis', 'published', '2026-10-07T04:30:00+07'),
('berani-presentasi-tatap-muka-menguatkan-mindset', 'Berani Presentasi Tatap Muka: Menguatkan Mindset', 'Malu, takut, belum percaya diri? Itu hal wajar. Cara menguatkan mindset dan membuka peluang presentasi atau sharing tatap muka (HOSHA) di lingkungan terdekat.',
$art$Beberapa waktu ini kita sering mendengar kata **HOSHA**.

- Ikut pembinaan, disuruh HOSHA.
- Baca artikel, diarahkan HOSHA.
- Lihat postingan sesama mitra, tentang HOSHA juga.

## Apa itu HOSHA?

**HOSHA (Home Sharing)** adalah presentasi dan sharing tatap muka: menjelaskan produk dan peluang usaha secara langsung kepada minimal 2 orang, di rumah atau tempat berkumpul.

## Mengapa perlu HOSHA?

Para mentor dan leader menganjurkannya karena sudah banyak mitra tumbuh lewat cara ini. Mereka sering berpesan: **keberhasilan itu bisa diduplikasi**. Kalau beliau-beliau bisa, Insyaa Allah kita juga bisa.

Kondisi sekarang juga memungkinkan kita memperbanyak ikhtiar secara offline. Pak Ippho pernah berpesan, "Mereka yang sukses adalah yang mau berkeringat." Berkeringat secara online, berkeringat juga secara offline. Artinya, promosi lewat WhatsApp dan presentasi tatap muka sebaiknya sama-sama diikhtiarkan.

## Bagaimana kalau belum bisa?

Hehehe, dulu kami juga begitu. HOSHA terasa sulit sekali, lalu muncul banyak alasan: malu, takut, belum percaya diri, belum ada waktu, belum dapat tempat.

*There is a will, there is a way.* Niatkan dulu karena Allah dan Rasul-Nya. Insyaa Allah, Allah berikan tahapan-tahapan yang mengantarkan kita untuk mulai.

## Tips menguatkan mindset dan membuka peluang

**1. Berdoa dan *re-meaning* (memaknai ulang).**
Mohon kepada Allah agar diteguhkan hati dan dibukakan peluang serta waktu untuk memulai. Kalau ada yang bilang kita seperti sales, maknai ulang saja: kita **agen kebaikan**. Kalau kurang nyaman dengan kata "demo", gunakan istilah "presentasi" atau "sharing". Kalau masih ada mental block, memaknai ulang istilah bisa menjadi solusi.

**2. Minta ridho pasangan, orang tua, dan anak.**
Orang-orang tercinta adalah *supporting system* terbaik. Kalau sudah meridhoi, kita bahkan bisa minta ditemani. Kalau belum, ini kesempatan untuk terus mendoakan agar Allah melembutkan hati mereka, dan membuktikan bahwa usaha ini membawa manfaat bagi keluarga, sekecil apa pun.

**3. Tawarkan ke lingkungan terdekat.**
Mulai dari sharing tentang kesehatan saat acara keluarga, kelompok pengajian, arisan, atau perkumpulan lain. Kami beberapa kali menawarkan lewat WhatsApp (kepada Bu RT, mitra, pelanggan, saudara, teman) dengan pesan seperti ini:

> Assalamualaikum warahmatullah wabarakatuh Bu/Pak. (Tanya kabar dan ngobrol sebentar.)
>
> Bu/Pak, ngapunten, saya dan teman-teman ingin mengadakan cek kesehatan gratis khusus untuk warga RT 01. Kalau kami adakan bulan ini, bagaimana nggeh? Insyaa Allah yang gratis dari kami cek tensi dan gula darah. 😊🙏

Kalau jawabannya penolakan, tidak apa-apa. Itu hal biasa. Cepat bangkit dan tawarkan lagi ke yang lain. Masih banyak yang mau menerima.

**4. Belum ada tempat? Mulai dari yang kecil.**
Bawa produk (minimal 1 botol) dan air mineral ke mana-mana. Saat ada kesempatan ngobrol, tawarkan dan ajak beliau mencoba. Dari sini kita makin terasah, makin terbiasa, makin berkurang groginya, dan jam terbang offline pun bertambah.

Terus semangat dan saling mendoakan ya,
**Akbar & Tila**$art$,
'mitra', 'bisnis', 'published', '2026-10-28T04:30:00+07'),
('hikmah-mempunyai-guru', 'Hikmah Mempunyai Guru', 'Dalam rangka Hari Guru: enam pertanyaan untuk menyadari betapa berharganya punya guru dan mentor yang peduli pada impian kita.',
$art$Selamat Hari Guru 🥰

Pernahkah kita merenung, betapa berharganya punya guru dan mentor? Coba jawab pertanyaan berikut:

- ✅ Adakah orang yang peduli dengan impian kita? Bahkan orang tua atau saudara mungkin tidak tahu apa impian kita.
- ✅ Adakah orang yang baru kita kenal tapi langsung peduli dan mendampingi kita mewujudkannya?
- ✅ Mungkin ada yang peduli, tapi apakah beliau juga membersamai sampai impian itu terwujud?
- ✅ Adakah orang yang memberi solusi nyata atas masalah kita?
- ✅ Adakah orang yang mengingatkan kita beramal saleh: berbakti pada orang tua, segera berangkat ke Tanah Suci, memperbaiki nafkah keluarga?
- ✅ Adakah orang selain orang tua kita yang menyebut nama kita dalam doanya?

Insyaa Allah, guru dan mentor yang baik seperti itu. Maka kita pun harus punya hasrat mempersembahkan yang terbaik, misalnya dengan tekun belajar dan menjalankan arahannya. Kita yang menabung untuk umrah, tapi guru kita yang ikut terharu dan bahagia.

Terima kasih untuk para guru dan mentor kami yang selalu mendoakan, memberi perhatian, peduli dengan impian-impian kami, dan terus bergerak membantu kesuksesan kami semua. Mohon maaf atas banyak salah dan khilaf kami: sering lambat merespons, sering tidak patuh, dan sering tidak langsung mempraktikkan arahan. Astaghfirullahal'adziim 🥹🙏

Semoga Allah senantiasa melindungi beliau sekeluarga, memudahkan beliau meluaskan manfaat, serta memberkahi ilmu, usia, dan rezekinya. Aamiin Yaa Mujiibas Saa'iliin 🤲

**Tila & Akbar**$art$,
'konsumen', 'kisah', 'published', '2026-11-25T04:30:00+07')
on conflict (slug) do nothing;
