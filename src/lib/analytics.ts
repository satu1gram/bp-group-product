// ============================================================
// analytics.ts — Google Analytics 4 + pelacakan klik WhatsApp
//
// Aktif hanya jika env VITE_GA4_ID diisi (contoh: G-XXXXXXXXXX).
// Atur di Cloudflare: Settings → Variables and Secrets (build), lalu deploy ulang.
// ============================================================

import { isInternal, recordWaClick, startVisit, WA_CODE_RE, withRef } from "./funnel";
import { WA_NUMBER } from "./site";

type GtagParams = Record<string, string | number | boolean | undefined>;

declare global {
    interface Window {
        dataLayer?: unknown[];
        gtag?: (...args: unknown[]) => void;
    }
}

const GA4_ID = import.meta.env.VITE_GA4_ID as string | undefined;
const CLARITY_ID = import.meta.env.VITE_CLARITY_ID as string | undefined;
let initialized = false;

/** Kirim event ke GA4. Aman dipanggil walau GA belum aktif. */
export function trackEvent(name: string, params: GtagParams = {}): void {
    if (typeof window === "undefined" || !window.gtag) return;
    window.gtag("event", name, params);
}

/** Teks tombol tanpa nama ikon Material Symbols (mis. "chat_bubble"). */
function linkText(link: HTMLAnchorElement): string {
    const clone = link.cloneNode(true) as HTMLElement;
    clone.querySelectorAll(".material-symbols-rounded, svg").forEach((el) => el.remove());
    return (clone.textContent || "").replace(/\s+/g, " ").trim().slice(0, 80);
}

/**
 * Siapkan link WhatsApp tepat sebelum dibuka: catat klik, lalu tempel kode unik di akhir pesan
 * (mis. `[K-HERO #7F3KQ]`) agar closing bisa dicocokkan di /admin → Laporan.
 */
export function tagWaLink(href: string, item: string | null = null): { href: string; code: string; intent: "beli" | "mitra" } {
    const url = new URL(href);
    const message = url.searchParams.get("text") ?? "";
    const code = message.match(WA_CODE_RE)?.[1]
        ?? (/mitra|bisnis|reseller|agen|paket/i.test(message) ? "M-LAIN" : "K-LAIN");
    const ref = recordWaClick(code, item);
    return {
        href: `${url.origin}${url.pathname}?text=${encodeURIComponent(withRef(message, code, ref))}`,
        code,
        intent: code.startsWith("M-") ? "mitra" : "beli",
    };
}

/** Klik link WhatsApp Mbak Tila di mana pun di halaman → event `click_whatsapp`. */
function handleDocumentClick(e: MouseEvent): void {
    const target = e.target as HTMLElement | null;
    // Hanya nomor Mbak Tila: tombol "bagikan ke WhatsApp" bukan klik order
    const link = target?.closest?.(`a[href*='wa.me/${WA_NUMBER}']`) as HTMLAnchorElement | null;
    if (!link || location.pathname.startsWith("/admin")) return;

    const item = (link.closest("[data-wa-item]") as HTMLElement | null)?.dataset.waItem ?? null;
    const tagged = tagWaLink(link.href, item);
    link.href = tagged.href;

    // Isi pesan sengaja tidak dikirim: bisa memuat nama atau keluhan pengunjung
    trackEvent("click_whatsapp", {
        section: link.closest("section[id], footer, nav, aside")?.id || link.closest("footer, nav, aside")?.tagName.toLowerCase() || "lainnya",
        cta_location: tagged.code,
        intent: tagged.intent,
        item: item ?? undefined,
        link_text: linkText(link),
    });
}

/** Kedalaman gulir 25/50/75/90% per halaman → event `scroll_depth`. */
function setupScrollDepth(): void {
    let sent = new Set<number>();
    let path = location.pathname;
    let ticking = false;
    const check = () => {
        ticking = false;
        if (location.pathname !== path) { path = location.pathname; sent = new Set(); }
        const max = document.documentElement.scrollHeight - innerHeight;
        if (max <= 0) return;
        const pct = (scrollY / max) * 100;
        for (const mark of [25, 50, 75, 90]) {
            if (pct >= mark && !sent.has(mark)) {
                sent.add(mark);
                trackEvent("scroll_depth", { percent: mark, page_path: path });
            }
        }
    };
    addEventListener("scroll", () => { if (!ticking) { ticking = true; requestAnimationFrame(check); } }, { passive: true });
}

/** Microsoft Clarity (gratis: rekaman sesi & peta gulir). Aktif bila VITE_CLARITY_ID diisi. */
function loadClarity(id: string): void {
    const w = window as unknown as { clarity?: ((...a: unknown[]) => void) & { q?: unknown[] } };
    w.clarity = w.clarity || Object.assign((...a: unknown[]) => { (w.clarity!.q = w.clarity!.q || []).push(a); }, {});
    const s = document.createElement("script");
    s.async = true;
    s.src = `https://www.clarity.ms/tag/${encodeURIComponent(id)}`;
    document.head.appendChild(s);
}

export function initAnalytics(): void {
    if (initialized || typeof window === "undefined") return;
    initialized = true;

    if (GA4_ID) {
        const script = document.createElement("script");
        script.async = true;
        script.src = `https://www.googletagmanager.com/gtag/js?id=${encodeURIComponent(GA4_ID)}`;
        document.head.appendChild(script);

        window.dataLayer = window.dataLayer || [];
        window.gtag = function gtag() {
            // eslint-disable-next-line prefer-rest-params
            window.dataLayer!.push(arguments);
        };
        window.gtag("js", new Date());
        window.gtag("config", GA4_ID, isInternal() ? { traffic_type: "internal" } : {});
    }

    if (CLARITY_ID) loadClarity(CLARITY_ID);

    startVisit();
    document.addEventListener("click", handleDocumentClick, { capture: true });
    setupScrollDepth();
}
