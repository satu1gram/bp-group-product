-- ============================================================
-- Catatan Tila: bagian 4 dari 4 Rabu pagi (Akbar & Tila), terbit dengan tanggal asli (backdate).
-- Jalankan di Supabase → SQL Editor. Aman dijalankan ulang (slug yang sudah ada dilewati).
-- Sumber naskah: docs/catatan-tila-siap-publish.md dan docs/catatan-tila-siap-publish-2.md
-- Semua tulisan langsung berstatus 'published'. Ganti ke 'draft' di kolom status bila ingin
-- meninjau dulu di /admin sebelum tayang. Gambar sampul belum ada (bisa ditambah di /admin).
-- ============================================================

alter table public.articles
  add column if not exists category text
  check (category is null or category in ('kisah', 'produk', 'sehat', 'bisnis', 'gaya-hidup'));

insert into public.articles (slug, title, excerpt, content, audience, category, status, published_at)
values('belajar-dari-lamine-yamal', 'Belajar dari Lamine Yamal', 'Dari pemain muda Spanyol Lamine Yamal kita belajar bahwa keberhasilan lahir dari kerja keras, disiplin, dan bangkit dari tantangan.',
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
