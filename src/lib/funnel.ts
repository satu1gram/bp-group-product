// ============================================================
// funnel.ts — catatan kunjungan & klik WhatsApp milik sendiri (tabel Supabase
// site_visits + wa_clicks), supaya closing bisa dilacak balik ke sumbernya.
// Anonim: tidak ada nama, nomor HP, IP, atau isi pesan. Gagal kirim = diabaikan.
// ============================================================

const URL_BASE = import.meta.env.VITE_SUPABASE_URL as string | undefined;
const KEY = import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY as string | undefined;

const VISIT_KEY = "katalog-kunjungan";
const INTERNAL_KEY = "katalog-internal";
/** Tanpa 0/O/1/I agar tidak salah baca saat Tila mengetik ulang. */
const REF_CHARS = "23456789ABCDEFGHJKLMNPQRSTUVWXYZ";

export interface Visit {
    id: string;
    source: string;
    campaign: string | null;
    landing_path: string;
    device: "hp" | "desktop";
}

const SOURCE_ALIASES: [RegExp, string][] = [
    [/^gemini(\.google\.|$)/, "gemini"],
    [/(^|\.)google\.|googlequicksearchbox/, "google"],
    [/(^|\.)(facebook|fb)\.|^(fb|facebook|meta)$/, "facebook"],
    [/(^|\.)instagram\.|^(ig|instagram)$/, "instagram"],
    [/(^|\.)threads\.|^threads$/, "threads"],
    [/(^|\.)tiktok\.|^tiktok$/, "tiktok"],
    [/(^|\.)(youtube\.|youtu\.be)|^youtube$/, "youtube"],
    [/whatsapp|(^|\.)wa\.me|^wa$/, "whatsapp"],
    [/(^|\.)bing\.|^bing$/, "bing"],
    [/chatgpt|openai/, "chatgpt"],
];

/** Sumber kunjungan: utm_source lebih dulu, lalu klik iklan, lalu situs perujuk. */
export function resolveSource(search: string, referrer: string, ownHost: string): string {
    const q = new URLSearchParams(search);
    const tidy = (raw: string) => {
        const v = raw.trim().toLowerCase();
        return (SOURCE_ALIASES.find(([re]) => re.test(v))?.[1] ?? v.replace(/^www\./, "").replace(/[^a-z0-9._-]+/g, "-")).slice(0, 60);
    };
    const paid = /cpc|ppc|paid|ads|iklan/i.test(q.get("utm_medium") ?? "");
    const utm = tidy(q.get("utm_source") ?? "");
    if (utm) return paid ? `${utm}-iklan`.slice(0, 60) : utm;
    if (q.get("gclid") || q.get("gbraid") || q.get("wbraid")) return "google-iklan";
    try {
        const host = new URL(referrer).hostname;
        if (host && host !== ownHost) return tidy(host) || "langsung";
    } catch {
        /* tanpa perujuk */
    }
    if (q.get("fbclid")) return "facebook";
    return "langsung";
}

export function makeRef(): string {
    const bytes = crypto.getRandomValues(new Uint8Array(5));
    return Array.from(bytes, (b) => REF_CHARS[b % REF_CHARS.length]).join("");
}

export const WA_CODE_RE = /\s*\[([KM]-[A-Z]+)(?: #[2-9A-Z]{5})?\]\s*$/;

/** Ganti/tempel `[KODE #REF]` di akhir pesan WhatsApp. */
export function withRef(message: string, code: string, ref: string | null): string {
    return `${message.replace(WA_CODE_RE, "")} [${code}${ref ? ` #${ref}` : ""}]`;
}

function post(table: string, row: Record<string, unknown>): void {
    if (!URL_BASE || !KEY) return;
    // keepalive: tetap terkirim walau halaman langsung berpindah ke WhatsApp
    fetch(`${URL_BASE}/rest/v1/${table}`, {
        method: "POST",
        keepalive: true,
        headers: { apikey: KEY, "Content-Type": "application/json", Prefer: "return=minimal" },
        body: JSON.stringify(row),
    }).catch(() => { /* statistik tidak boleh mengganggu pengunjung */ });
}

/** Perangkat yang pernah membuka /admin sebagai admin tidak ikut dihitung. */
export function markInternal(): void {
    try { localStorage.setItem(INTERNAL_KEY, "1"); } catch { /* abaikan */ }
}

export function isInternal(): boolean {
    try { return localStorage.getItem(INTERNAL_KEY) === "1"; } catch { return false; }
}

const shouldRecord = () => Boolean(URL_BASE && KEY) && !isInternal() && !navigator.webdriver && !location.pathname.startsWith("/admin");

let visit: Visit | null = null;

/** Mulai (atau lanjutkan) kunjungan di tab ini. */
export function startVisit(): void {
    if (!shouldRecord() || visit) return;
    try {
        const saved = sessionStorage.getItem(VISIT_KEY);
        if (saved) { visit = JSON.parse(saved) as Visit; return; }
    } catch { /* buat baru */ }
    visit = {
        id: crypto.randomUUID(),
        source: resolveSource(location.search, document.referrer, location.hostname),
        campaign: new URLSearchParams(location.search).get("utm_campaign")?.slice(0, 80) || null,
        landing_path: location.pathname.slice(0, 160),
        device: matchMedia("(pointer: coarse)").matches ? "hp" : "desktop",
    };
    try { sessionStorage.setItem(VISIT_KEY, JSON.stringify(visit)); } catch { /* abaikan */ }
    post("site_visits", { ...visit });
}

/** Catat klik WhatsApp. Mengembalikan kode unik untuk pesan, atau null bila tidak dicatat. */
export function recordWaClick(code: string, item: string | null): string | null {
    if (!shouldRecord()) return null;
    startVisit();
    if (!visit) return null;
    const ref = makeRef();
    post("wa_clicks", {
        visit_id: visit.id, ref, code, item: item?.slice(0, 120) || null,
        page_path: location.pathname.slice(0, 160), source: visit.source, landing_path: visit.landing_path,
    });
    return ref;
}
