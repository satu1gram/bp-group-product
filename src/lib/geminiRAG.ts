// ============================================================
// geminiRAG.ts — AI Advisor via Supabase Edge Function `ai-konsultasi`
// Aturan jawaban & testimoni ada di konsultasi.ts
// ============================================================

import { supabase } from "@/integrations/supabase/client";
import { hanyaPilihan, isDarurat, jawabanLokal, kataTestimoni, testimoniLayak } from "@/lib/konsultasi";

// ── Tipe data ─────────────────────────────────────────────────────
export interface RAGResult {
    empati: string;
    edukasi: string;
    tips_gaya_hidup: { icon: string; title: string; description: string }[];
    rekomendasi: { name: string; emoji: string; reason: string; price: string }[];
    cta: string;
    testimonials?: { id: string; text: string; sender: string }[];
}

// ── Cache ──────────────────────────────────────────────────────────
const CACHE_TTL_HOURS = 24;
const CACHE_PREFIX = 'bp_gemini_v3_';

interface CacheEntry { value: string; expiry: number; }

function buildCacheKey(input: string): string {
    const normalized = input.toLowerCase().trim().replace(/\s+/g, ' ').substring(0, 200);
    return CACHE_PREFIX + btoa(encodeURIComponent(normalized)).replace(/=/g, '');
}

function readCache(key: string): string | null {
    try {
        const raw = localStorage.getItem(key);
        if (!raw) return null;
        const entry: CacheEntry = JSON.parse(raw);
        if (Date.now() > entry.expiry) { localStorage.removeItem(key); return null; }
        return entry.value;
    } catch { return null; }
}

function writeCache(key: string, value: string): void {
    try {
        localStorage.setItem(key, JSON.stringify({ value, expiry: Date.now() + CACHE_TTL_HOURS * 3600000 }));
    } catch { /* storage full */ }
}

export function clearExpiredCache(): void {
    const keys = Object.keys(localStorage).filter(k => k.startsWith(CACHE_PREFIX));
    for (const key of keys) {
        try {
            const raw = localStorage.getItem(key);
            if (!raw) continue;
            const entry: CacheEntry = JSON.parse(raw);
            if (Date.now() > entry.expiry) localStorage.removeItem(key);
        } catch { localStorage.removeItem(key); }
    }
}

// Prompt AI aktif ada di Supabase Edge Function `ai-konsultasi`.
// Pedoman klaim BPOM untuk prompt tersebut: docs/pedoman-klaim-bpom.md

// ── Testimoni ─────────────────────────────────────────────────────
export async function searchTestimonials(query: string, limit: number = 6): Promise<any[]> {
    const kata = kataTestimoni(query);
    if (!kata.length) return [];
    try {
        const { data, error } = await supabase
            .from('telegram_messages' as any)
            .select('*')
            .eq('is_testimoni', true)
            .eq('status', 'approved')
            .or(kata.map(k => `content.ilike.%${k}%`).join(','))
            .order('created_at', { ascending: false })
            .limit(60);
        if (error) throw error;
        return ((data || []) as any[]).filter(t => testimoniLayak(t.content || '')).slice(0, limit);
    } catch (err) {
        console.error('[AI] Testimoni gagal dimuat:', err);
        return [];
    }
}

// ── Jawaban AI untuk cerita bebas ─────────────────────────────────
async function tanyaAI(userInput: string): Promise<RAGResult> {
    const cacheKey = buildCacheKey(userInput);
    const cached = readCache(cacheKey);
    if (cached) {
        try { return JSON.parse(cached); } catch { localStorage.removeItem(cacheKey); }
    }

    const supabaseKey = import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY;
    const response = await fetch(`${import.meta.env.VITE_SUPABASE_URL}/functions/v1/ai-konsultasi`, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json',
            'Authorization': `Bearer ${supabaseKey}`,
            'apikey': supabaseKey,
        },
        body: JSON.stringify({ userInput }),
        signal: AbortSignal.timeout(15000),
    });
    if (!response.ok) throw new Error(`Edge function error ${response.status}`);
    const parsed = await response.json();
    if (parsed.error || !Array.isArray(parsed.rekomendasi) || !Array.isArray(parsed.tips_gaya_hidup)) {
        throw new Error(parsed.error || 'Jawaban AI tidak lengkap');
    }
    writeCache(cacheKey, JSON.stringify(parsed));
    return parsed;
}

// ── Fungsi utama ──────────────────────────────────────────────────
export async function generateAIAdvice(selectedComplaints: string[], complaintText: string): Promise<RAGResult> {
    const userInput = (complaintText || selectedComplaints.join(', ')).trim();

    const jawab = async (): Promise<RAGResult> => {
        // Pilihan tombol & keluhan darurat tidak perlu menunggu AI
        if (!userInput || hanyaPilihan(userInput) || isDarurat(userInput)) return jawabanLokal(userInput);
        try {
            return await tanyaAI(userInput);
        } catch (err) {
            console.error('[AI] Memakai jawaban cadangan:', err);
            return jawabanLokal(userInput);
        }
    };

    const [hasil, testimonials] = await Promise.all([jawab(), searchTestimonials(userInput)]);
    return { ...hasil, testimonials };
}
