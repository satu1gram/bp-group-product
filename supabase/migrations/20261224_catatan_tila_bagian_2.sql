-- ============================================================
-- Catatan Tila: bagian 2 dari 4 Rabu pagi (Akbar & Tila), terbit dengan tanggal asli (backdate).
-- Jalankan di Supabase → SQL Editor. Aman dijalankan ulang (slug yang sudah ada dilewati).
-- Sumber naskah: docs/catatan-tila-siap-publish.md dan docs/catatan-tila-siap-publish-2.md
-- Semua tulisan langsung berstatus 'published'. Ganti ke 'draft' di kolom status bila ingin
-- meninjau dulu di /admin sebelum tayang. Gambar sampul belum ada (bisa ditambah di /admin).
-- ============================================================

alter table public.articles
  add column if not exists category text
  check (category is null or category in ('kisah', 'produk', 'sehat', 'bisnis', 'gaya-hidup'));

insert into public.articles (slug, title, excerpt, content, audience, category, status, published_at)
values('syaban-bulan-persiapan-menyambut-ramadhan', 'Sya''ban, Bulan Persiapan Menyambut Ramadhan', 'Seperti menyambut tamu agung, Ramadhan perlu dipersiapkan. Sya''ban adalah waktunya menyiapkan hati, ibadah, dan rencana.',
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
'mitra', 'bisnis', 'published', '2025-09-17T04:30:00+07')
on conflict (slug) do nothing;
