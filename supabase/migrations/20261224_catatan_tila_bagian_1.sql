-- ============================================================
-- Catatan Tila: bagian 1 dari 4 Rabu pagi (Akbar & Tila), terbit dengan tanggal asli (backdate).
-- Jalankan di Supabase → SQL Editor. Aman dijalankan ulang (slug yang sudah ada dilewati).
-- Sumber naskah: docs/catatan-tila-siap-publish.md dan docs/catatan-tila-siap-publish-2.md
-- Semua tulisan langsung berstatus 'published'. Ganti ke 'draft' di kolom status bila ingin
-- meninjau dulu di /admin sebelum tayang. Gambar sampul belum ada (bisa ditambah di /admin).
-- ============================================================

alter table public.articles
  add column if not exists category text
  check (category is null or category in ('kisah', 'produk', 'sehat', 'bisnis', 'gaya-hidup'));

insert into public.articles (slug, title, excerpt, content, audience, category, status, published_at)
values('labbaik-menghadirkan-semangat-baitullah-dalam-bisnis', 'Labbaik: Menghadirkan Semangat Baitullah dalam Bisnis', 'Berangkat haji dan umrah adalah undangan Allah. Pelajaran dari semangat ihram untuk menjaga diri dan fokus dalam berusaha.',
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
'konsumen', 'kisah', 'published', '2025-01-29T04:30:00+07')
on conflict (slug) do nothing;
