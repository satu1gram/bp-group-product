import { describe, expect, it } from "vitest";
import { ATURAN, COMPLAINT_OPTIONS, hanyaPilihan, isMedis, jawabanLokal, kataTestimoni, testimoniLayak } from "../konsultasi";
import { KATALOG_PRODUCTS } from "@/data/katalogProducts";
import { checkClaims } from "../bpomChecker";

const nama = (t: string) => jawabanLokal(t).rekomendasi.map((r) => r.name);

describe("konsultasi", () => {
    it.each(COMPLAINT_OPTIONS)("pilihan %s memberi produknya sendiri tanpa klaim terlarang", (opt) => {
        const j = jawabanLokal(opt);
        const harap = ATURAN[opt].produk.map((id) => KATALOG_PRODUCTS.find((p) => p.id === id)!.name);
        expect(hanyaPilihan(opt)).toBe(true);
        expect(j.rekomendasi.map((r) => r.name)).toEqual(harap);
        expect(j.tips_gaya_hidup).toHaveLength(3);
        expect(j.empati).toBe(ATURAN[opt].empati);
        expect(checkClaims(JSON.stringify(j))).toEqual([]);
    });
    it("semua pilihan punya aturan", () => expect(Object.keys(ATURAN).sort()).toEqual([...COMPLAINT_OPTIONS].sort()));
    it("parfum hanya memberi parfum", () => {
        expect(nama("Parfum & Wangi")).toEqual(["Belgie Luxury Perfume"]);
        expect(nama("cari parfum buat kado")).toEqual(["Belgie Luxury Perfume"]);
    });
    it("gabungan pilihan mewakili semua kebutuhan", () =>
        expect(nama("Badan Pegal, Parfum & Wangi")).toEqual(["Brassic Pro", "Belgie Luxury Perfume"]));
    it("semua pilihan sekaligus tetap memuat tiap produk utama", () => {
        const n = nama(COMPLAINT_OPTIONS.join(", "));
        for (const o of COMPLAINT_OPTIONS) {
            const ids = ATURAN[o].produk.map((id) => KATALOG_PRODUCTS.find((p) => p.id === id)!.name);
            expect(ids.some((x) => n.includes(x))).toBe(true);
        }
    });
    it("cerita bebas bukan pilihan tombol", () => expect(hanyaPilihan("Badan Pegal, habis olahraga")).toBe(false));
    it("hamil & darurat tanpa produk dan testimoni", () => {
        for (const t of ["saya hamil dan lemas", "dada nyeri dan sesak napas"]) {
            expect(nama(t)).toEqual([]);
            expect(kataTestimoni(t)).toEqual([]);
        }
        expect(jawabanLokal("dada nyeri dan sesak napas").empati).toContain("119");
    });
    it("diabetes diarahkan ke dokter tanpa testimoni", () => {
        expect(jawabanLokal("saya punya diabetes").empati).toContain("dokter");
        expect(kataTestimoni("saya punya diabetes")).toEqual([]);
        expect(isMedis("Kurangi Gula")).toBe(false);
    });
    it("tidak dikenali: tidak asal memberi produk", () => expect(nama("halo apa kabar")).toEqual([]));
    it("testimoni berisi klaim disaring", () => {
        expect(testimoniLayak("Alhamdulillah sembuh dari asam urat")).toBe(false);
        expect(testimoniLayak("Paketnya cepat sampai, wanginya enak")).toBe(true);
    });
});
