// ============================================================
// konsultasi.ts — aturan "Bantu Pilih Produk" di beranda.
//  - Pilihan tombol dijawab langsung dari daftar ini (tanpa AI), jadi selalu cocok dan cepat.
//  - Cerita bebas dijawab AI; bila AI gagal, daftar ini juga yang dipakai.
// Daftar kata DARURAT / MEDIS / TANPA_PRODUK harus sama dengan Edge Function
// `ai-konsultasi` di repo rekapanmitra.
// ============================================================

import { KATALOG_PRODUCTS } from "@/data/katalogProducts";
import { checkClaims } from "@/lib/bpomChecker";

export interface Tip { icon: string; title: string; description: string }
export interface Rekomendasi { name: string; emoji: string; reason: string; price: string }
export interface Jawaban {
    empati: string;
    edukasi: string;
    tips_gaya_hidup: Tip[];
    rekomendasi: Rekomendasi[];
    cta: string;
}

interface Aturan {
    /** Kata yang dikenali pada cerita bebas */
    kata: RegExp;
    empati: string;
    tips: [string, string, string][];
    produk: string[];
    /** Kata pencarian testimoni; kosong = tanpa testimoni */
    cari: string[];
}

export const ATURAN: Record<string, Aturan> = {
    "Parfum & Wangi": {
        kata: /parfum|perfume|wangi|aroma|bau badan/i,
        empati: "Wangi yang pas memang bikin lebih percaya diri, baik untuk harian maupun acara spesial.",
        tips: [
            ["✨", "Semprot di pakaian", "Semprotkan dari jarak sekitar 15–20 cm dan biarkan kering sendiri."],
            ["👕", "Coba di area kecil", "Untuk kain berwarna terang, tes dulu di bagian dalam pakaian."],
            ["🧴", "Simpan di tempat sejuk", "Jauhkan botol dari panas dan sinar matahari langsung."],
        ],
        produk: ["belgie-luxury-perfume"],
        cari: ["parfum", "wangi"],
    },
    "Perawatan Rambut": {
        kata: /rambut|rontok|ketombe|kulit kepala|botak/i,
        empati: "Rambut yang terawat bikin penampilan lebih segar. Perawatan kecil yang rutin lebih terasa daripada sesekali.",
        tips: [
            ["💆", "Pijat kulit kepala", "Pijat lembut dengan ujung jari 3–5 menit setiap hari."],
            ["🥚", "Protein cukup", "Telur, ikan, tempe, dan kacang-kacangan baik untuk rambut."],
            ["🌬️", "Kurangi panas", "Batasi catok dan pengering rambut bersuhu tinggi."],
        ],
        produk: ["belgie-hair-tonic"],
        cari: ["rambut", "hair tonic"],
    },
    "Perawatan Kulit": {
        kata: /kulit|wajah|muka|flek|jerawat|kusam|keriput|garis halus|skincare/i,
        empati: "Merawat kulit itu soal rutinitas sederhana yang konsisten, tidak harus rumit.",
        tips: [
            ["🌞", "Pagi: bersih dan lindungi", "Cuci muka, lalu pakai krim siang dengan SPF sebelum beraktivitas."],
            ["🌙", "Malam: bersih dan rawat", "Bersihkan wajah dari debu dan riasan sebelum memakai krim malam."],
            ["🧪", "Uji tempel", "Coba produk baru di area kecil dulu selama 1–2 hari."],
        ],
        produk: ["belgie-facial-wash", "belgie-serum", "belgie-day-cream", "belgie-night-cream"],
        cari: ["belgie", "flek", "kulit"],
    },
    "Nutrisi Anak": {
        kata: /\banak|si kecil|balita|susah makan|nafsu makan/i,
        empati: "Wajar kalau ingin si kecil tumbuh sehat dan aktif. Kebiasaan kecil di rumah sangat membantu.",
        tips: [
            ["🕒", "Jadwal makan teratur", "Makan utama dan camilan sehat di jam yang sama setiap hari."],
            ["🥦", "Sajikan menarik", "Bentuk dan warna makanan yang menarik membuat anak mau mencoba."],
            ["⚽", "Main di luar", "Aktivitas fisik dan sinar matahari pagi baik untuk tumbuh kembang."],
        ],
        produk: ["british-propolis-green"],
        cari: ["anak"],
    },
    "Mata Sering Menatap Layar": {
        kata: /\bmata\b|layar|gadget|laptop/i,
        empati: "Seharian menatap layar memang bikin mata terasa lelah. Beri jeda sebentar, ya.",
        tips: [
            ["👁️", "Aturan 20-20-20", "Setiap 20 menit, lihat objek sejauh sekitar 6 meter selama 20 detik."],
            ["💡", "Atur layar", "Sesuaikan kecerahan dengan ruangan dan jaga jarak sekitar satu lengan."],
            ["😌", "Jangan lupa berkedip", "Saat fokus kita jarang berkedip. Berkediplah pelan beberapa kali."],
        ],
        produk: ["brassic-eye"],
        cari: ["brassic eye"],
    },
    "Kurangi Gula": {
        kata: /\bgula\b|manis|stevia/i,
        empati: "Mengurangi gula itu langkah bagus. Pelan-pelan saja supaya lidah sempat terbiasa.",
        tips: [
            ["🥄", "Kurangi bertahap", "Kurangi satu sendok gula dari minuman setiap minggu."],
            ["🏷️", "Cek label", "Perhatikan kandungan gula pada minuman dan camilan kemasan."],
            ["🍎", "Pilih buah utuh", "Untuk camilan manis, pilih buah utuh dibanding jus bergula."],
        ],
        produk: ["steffi-pro"],
        cari: ["steffi"],
    },
    "Badan Pegal": {
        kata: /pegal|nyeri (otot|sendi|punggung|badan)|sendi|otot|encok|linu/i,
        empati: "Badan pegal memang bikin aktivitas kurang nyaman. Semoga lekas lebih enakan, ya.",
        tips: [
            ["🧘", "Peregangan pagi", "5–10 menit peregangan ringan setelah bangun tidur."],
            ["🔥", "Kompres hangat", "Kompres area yang pegal dengan handuk hangat sekitar 15 menit."],
            ["🚶", "Jeda dari duduk", "Berdiri dan bergerak sebentar setiap 30–60 menit duduk."],
        ],
        produk: ["brassic-pro"],
        cari: ["pegal"],
    },
    "Istirahat Nyaman": {
        kata: /tidur|insomnia|begadang|istirahat|gelisah/i,
        empati: "Istirahat yang kurang nyaman terasa sepanjang hari. Yuk mulai dari kebiasaan sebelum tidur.",
        tips: [
            ["⏰", "Jam tidur tetap", "Tidur dan bangun di jam yang sama setiap hari, termasuk akhir pekan."],
            ["📵", "Jauhkan HP", "Matikan atau jauhkan HP sekitar satu jam sebelum tidur."],
            ["☕", "Batasi kafein", "Kurangi kopi dan teh pekat setelah siang hari."],
        ],
        produk: ["brassic-pro"],
        cari: ["tidur"],
    },
    "Fokus Belajar & Kerja": {
        kata: /fokus|konsentrasi|belajar|ingatan|mudah lupa/i,
        empati: "Menjaga fokus seharian tidak mudah. Jeda dan istirahat yang cukup ikut menentukan.",
        tips: [
            ["⏱️", "Kerja per sesi", "Fokus 25 menit, lalu jeda 5 menit sebelum lanjut."],
            ["🍳", "Sarapan bergizi", "Pilih sumber protein seperti telur, ikan, atau tempe."],
            ["🔕", "Matikan notifikasi", "Singkirkan HP dari meja saat mengerjakan hal penting."],
        ],
        produk: ["bp-norway"],
        cari: ["fokus"],
    },
    "Stamina Harian": {
        kata: /stamina|energi|lemas|lemes|capek|letih|lelah/i,
        empati: "Jadwal padat memang menguras tenaga. Tubuh juga perlu diberi waktu mengisi ulang.",
        tips: [
            ["💧", "Cukup minum", "Minum air putih yang cukup sepanjang hari."],
            ["😴", "Tidur 7–8 jam", "Usahakan jam tidur yang konsisten, termasuk di akhir pekan."],
            ["🚶", "Mulai dari ringan", "Jalan kaki santai, lalu tambah durasinya sedikit demi sedikit."],
        ],
        produk: ["british-propolis", "bp-norway"],
        cari: ["stamina"],
    },
    "Musim Pancaroba": {
        kata: /pancaroba|cuaca|musim|\bflu\b|batuk|pilek|masuk angin/i,
        empati: "Cuaca yang berubah-ubah memang bikin badan perlu perhatian lebih.",
        tips: [
            ["🧼", "Cuci tangan", "Cuci tangan dengan sabun sebelum makan dan sepulang dari luar."],
            ["☔", "Siap sedia", "Bawa jaket atau payung, dan segera ganti baju yang basah."],
            ["🍲", "Makan hangat bergizi", "Perbanyak sayur, buah, dan lauk berprotein."],
        ],
        produk: ["british-propolis", "british-propolis-green"],
        cari: ["pancaroba", "daya tahan"],
    },
    "Daya Tahan Tubuh": {
        kata: /daya tahan|imun|gampang sakit|mudah sakit|drop/i,
        empati: "Menjaga daya tahan tubuh itu investasi harian untuk kamu dan keluarga.",
        tips: [
            ["🥗", "Piring berwarna", "Isi setengah piring dengan sayur dan buah beragam warna."],
            ["😴", "Tidur 7–8 jam", "Usahakan jam tidur yang konsisten, termasuk di akhir pekan."],
            ["🏃", "Bergerak 30 menit", "Jalan kaki, bersepeda, atau senam ringan hampir setiap hari."],
        ],
        produk: ["british-propolis", "british-propolis-green"],
        cari: ["daya tahan", "imun"],
    },
};

// Pilihan berupa kebutuhan umum (bukan nama penyakit) agar sesuai aturan klaim BPOM.
export const COMPLAINT_OPTIONS = [
    "Daya Tahan Tubuh", "Nutrisi Anak", "Stamina Harian", "Istirahat Nyaman",
    "Mata Sering Menatap Layar", "Kurangi Gula", "Badan Pegal", "Fokus Belajar & Kerja",
    "Musim Pancaroba", "Perawatan Rambut", "Perawatan Kulit", "Parfum & Wangi",
];

const DARURAT = /sesak na[fp]as|(sulit|susah) bernapas|nyeri dada|dada (terasa )?(sakit|nyeri)|pingsan|tidak sadar|kejang|muntah darah|batuk darah|bab berdarah|pendarahan|perdarahan|lumpuh|bicara pelo|bunuh diri|mengakhiri hidup|overdosis|keracunan/i;
const MEDIS = /diabet|kencing manis|gula darah|asam urat|kolesterol|hipertensi|darah tinggi|tensi|kanker|tumor|kista|miom|stroke|jantung|ginjal|liver|hepatitis|tbc|asma|maag|gerd|lambung|epilepsi|autoimun|lupus|hiv|hamil|menyusui|promil|program hamil|operasi|kemo|insulin|obat dokter|minum obat|resep|alergi|bayi|demam|depresi/i;
const TANPA_PRODUK = /kanker|tumor|stroke|jantung|ginjal|liver|hepatitis|tbc|epilepsi|autoimun|lupus|hiv|hamil|menyusui|promil|operasi|kemo|insulin|bayi|depresi|alergi/i;

export const isDarurat = (teks: string) => DARURAT.test(teks);
/** Keluhan medis/darurat: jangan tampilkan testimoni, arahkan ke tenaga kesehatan. */
export const isMedis = (teks: string) => DARURAT.test(teks) || MEDIS.test(teks);

const KE_DOKTER = "Untuk kondisi ini, sebaiknya periksa dan ikuti anjuran dokter dulu. Jangan menghentikan obat, dan tanyakan ke dokter sebelum menambah produk apa pun.";

/** Kebutuhan yang cocok: dari tombol yang dipilih, atau dikenali dari kata dalam cerita. */
export function cariKebutuhan(teks: string): string[] {
    const sisa = pecah(teks);
    if (sisa.length && sisa.every((s) => s in ATURAN)) return [...new Set(sisa)];
    return Object.keys(ATURAN).filter((k) => teks.includes(k) || ATURAN[k].kata.test(teks));
}

const pecah = (teks: string) => teks.split(",").map((s) => s.trim()).filter(Boolean);

/** Benar bila isian hanya berupa pilihan tombol, tanpa cerita tambahan. */
export const hanyaPilihan = (teks: string) => {
    const bagian = pecah(teks);
    return bagian.length > 0 && bagian.every((s) => s in ATURAN);
};

/** Ambil bergiliran dari tiap daftar agar semua kebutuhan terwakili. */
function selang<T>(daftar: T[][], maks: number): T[] {
    const hasil: T[] = [];
    for (let i = 0; i < Math.max(0, ...daftar.map((d) => d.length)); i++)
        for (const d of daftar) if (i < d.length && !hasil.includes(d[i])) hasil.push(d[i]);
    return hasil.slice(0, maks);
}

export function jawabanLokal(teks: string): Jawaban {
    if (isDarurat(teks)) {
        return {
            empati: "Keluhan yang kamu ceritakan perlu ditangani segera. Tolong hubungi 119 atau datang ke IGD terdekat sekarang, dan minta ditemani orang terdekat.",
            edukasi: "", tips_gaya_hidup: [], rekomendasi: [], cta: "",
        };
    }

    const kunci = cariKebutuhan(teks);
    const aturan = kunci.map((k) => ATURAN[k]);
    let empati = aturan.length === 1
        ? aturan[0].empati
        : aturan.length > 1
            ? "Terima kasih sudah bercerita. Ini langkah sederhana dan pilihan produk untuk kebutuhanmu."
            : "Terima kasih sudah bercerita. Supaya tidak salah pilih, ceritakan kebutuhanmu ke Mbak Tila lewat WhatsApp, ya.";
    if (isMedis(teks)) empati = `Terima kasih sudah bercerita. ${KE_DOKTER}`;

    const tips = selang((aturan.length ? aturan : [ATURAN["Daya Tahan Tubuh"]]).map((a) => a.tips), 3);
    const ids = TANPA_PRODUK.test(teks) ? [] : selang(aturan.map((a) => a.produk), Math.max(4, aturan.length));

    return {
        empati,
        edukasi: "",
        tips_gaya_hidup: tips.map(([icon, title, description]) => ({ icon, title, description })),
        rekomendasi: ids.flatMap((id) => {
            const p = KATALOG_PRODUCTS.find((x) => x.id === id);
            return p ? [{ name: p.name, emoji: "🌿", reason: p.benefits[0], price: p.price }] : [];
        }),
        cta: "",
    };
}

/** Kata kunci pencarian testimoni. Kosong = jangan tampilkan testimoni. */
export function kataTestimoni(teks: string): string[] {
    if (isMedis(teks)) return [];
    return [...new Set(cariKebutuhan(teks).flatMap((k) => ATURAN[k].cari))];
}

const KLAIM_TAMBAHAN = /gula darah|\bsembuh|menyembuh|penyakit|promil|hamil|nyeri sendi|rematik|benjolan|operasi|opname|rumah sakit|dokter/i;

/** Testimoni yang memuat klaim kesehatan tidak ditampilkan di samping rekomendasi produk. */
export const testimoniLayak = (isi: string) => !KLAIM_TAMBAHAN.test(isi) && checkClaims(isi).length === 0;
