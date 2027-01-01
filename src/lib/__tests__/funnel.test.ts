import { describe, expect, it } from "vitest";
import { makeRef, resolveSource, WA_CODE_RE, withRef } from "../funnel";

const host = "katalog.mitrabp.biz.id";

describe("resolveSource", () => {
    it.each([
        ["", "", "langsung"],
        ["", "https://katalog.mitrabp.biz.id/mitra", "langsung"],
        ["", "https://www.google.com/", "google"],
        ["", "android-app://com.google.android.googlequicksearchbox/", "google"],
        ["", "https://gemini.google.com/", "gemini"],
        ["", "https://chatgpt.com/", "chatgpt"],
        ["", "https://l.instagram.com/", "instagram"],
        ["?fbclid=x", "", "facebook"],
        ["?gclid=x", "https://www.google.com/", "google-iklan"],
        ["?utm_source=ig&utm_medium=paid", "", "instagram-iklan"],
        ["?utm_source=whatsapp&utm_medium=share", "", "whatsapp"],
        ["?utm_source=Brosur%20Pameran", "", "brosur-pameran"],
        ["", "https://blog.contoh.id/a", "blog.contoh.id"],
    ])("%s %s → %s", (s, r, out) => expect(resolveSource(s, r, host)).toBe(out));
});

describe("kode WhatsApp", () => {
    it("menempel dan mengganti kode unik, tidak menumpuk", () => {
        const a = withRef("Halo [K-HERO]", "K-HERO", "7F3KQ");
        expect(a).toBe("Halo [K-HERO #7F3KQ]");
        expect(withRef(a, "K-HERO", "ABCDE")).toBe("Halo [K-HERO #ABCDE]");
        expect(a.match(WA_CODE_RE)?.[1]).toBe("K-HERO");
    });
    it("ref sesuai aturan tabel", () => {
        for (let i = 0; i < 500; i++) expect(makeRef()).toMatch(/^[2-9A-HJ-NP-Z]{5}$/);
    });
});
