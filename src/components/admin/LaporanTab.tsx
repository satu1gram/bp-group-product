// Tab "Laporan" di /admin: pengunjung → klik WhatsApp → closing, dan pencatatan closing.
import { useCallback, useEffect, useState, type FormEvent } from "react";
import { supabase } from "@/integrations/supabase/client";
import { formatTanggal, todayJakarta } from "@/lib/site";

// eslint-disable-next-line @typescript-eslint/no-explicit-any
const db = supabase as any;

type Status = "klik" | "chat" | "closing" | "batal";
const STATUS_LABEL: Record<Status, string> = { klik: "Belum dicek", chat: "Chat masuk", closing: "Closing", batal: "Tidak jadi" };

interface Row { nama: string; pengunjung: number | null; klik: number; closing: number; omzet: number }
interface Report {
    pengunjung: number; klik: number; closing: number; closing_mitra: number; closing_web: number; omzet: number;
    sumber: Row[]; halaman: Row[]; tombol: Row[]; produk: Row[];
}
interface Click {
    id: string; ref: string | null; code: string; item: string | null; source: string; landing_path: string | null;
    is_manual: boolean; status: Status; order_value: number | null; note: string | null; closed_at: string | null; created_at: string;
}
const CLICK_COLUMNS = "id,ref,code,item,source,landing_path,is_manual,status,order_value,note,closed_at,created_at";

const SETUP_HINT = "Laporan belum aktif. Jalankan supabase/migrations/20270101_laporan_closing.sql di Supabase → SQL Editor.";
/** Di bawah jumlah ini persentase mudah menyesatkan. */
const MIN_CLICKS = 30;

const rupiah = (n: number) => `Rp${new Intl.NumberFormat("id-ID").format(n)}`;
const persen = (a: number, b: number) => (b > 0 ? `${((a / b) * 100).toLocaleString("id-ID", { maximumFractionDigits: 1 })}%` : "–");
const parseRupiah = (v: string) => (v.replace(/\D/g, "") ? Number(v.replace(/\D/g, "")) : null);
const jam = (iso: string) => new Intl.DateTimeFormat("id-ID", { hour: "2-digit", minute: "2-digit", timeZone: "Asia/Jakarta" }).format(new Date(iso));

function Breakdown({ title, rows, visitors = false }: { title: string; rows: Row[]; visitors?: boolean }) {
    return (
        <div className="adm-card adm-report-table">
            <h3>{title}</h3>
            {rows.length === 0 ? <p className="adm-item-meta">Belum ada data.</p> : (
                <div className="adm-table-scroll">
                    <table>
                        <thead>
                            <tr><th>Nama</th>{visitors && <th>Pengunjung</th>}<th>Klik WA</th><th>Closing</th><th>Omzet</th></tr>
                        </thead>
                        <tbody>
                            {rows.map((r) => (
                                <tr key={r.nama}>
                                    <td>{r.nama}</td>
                                    {visitors && <td>{r.pengunjung ?? 0}</td>}
                                    <td>{r.klik}</td><td>{r.closing}</td><td>{r.omzet ? rupiah(r.omzet) : "–"}</td>
                                </tr>
                            ))}
                        </tbody>
                    </table>
                </div>
            )}
        </div>
    );
}

function ClickItem({ click, onSaved, onError }: { click: Click; onSaved: (c: Click) => void; onError: (t: string) => void }) {
    const [closing, setClosing] = useState(false);
    const [value, setValue] = useState(click.order_value ? String(click.order_value) : "");
    const [busy, setBusy] = useState(false);

    const save = async (status: Status, orderValue: number | null) => {
        setBusy(true);
        const patch = { status, order_value: status === "closing" ? orderValue : null, closed_at: status === "closing" ? click.closed_at ?? new Date().toISOString() : null };
        const { error } = await db.from("wa_clicks").update(patch).eq("id", click.id);
        setBusy(false);
        if (error) return onError(`Gagal menyimpan: ${error.message}`);
        setClosing(false);
        onSaved({ ...click, ...patch });
    };

    return (
        <div className="adm-item adm-lead">
            <div>
                <div className="adm-item-title">
                    {click.ref ? `#${click.ref}` : "Dicatat manual"} · {click.code.startsWith("M-") ? "Calon mitra" : "Pembeli"}
                    {click.status === "closing" && <span className="adm-badge adm-badge-live">Closing{click.order_value ? ` ${rupiah(click.order_value)}` : ""}</span>}
                </div>
                <div className="adm-item-meta">
                    {formatTanggal(click.created_at)}{!click.is_manual && ` ${jam(click.created_at)}`} · {click.code}
                    {click.item && ` · ${click.item}`} · dari {click.source}{click.landing_path && ` · masuk lewat ${click.landing_path}`}
                    {click.note && ` · ${click.note}`}
                </div>
            </div>
            <div className="adm-lead-actions">
                {closing ? (
                    <form className="adm-closing-form" onSubmit={(e) => { e.preventDefault(); save("closing", parseRupiah(value)); }}>
                        <input autoFocus inputMode="numeric" aria-label="Nilai order (Rp)" placeholder="Nilai order, mis. 250000" value={value} onChange={(e) => setValue(e.target.value)} />
                        <button type="submit" className="site-btn-wa" disabled={busy}>Simpan</button>
                        <button type="button" className="site-btn-outline" onClick={() => setClosing(false)}>Batal</button>
                    </form>
                ) : (
                    <select aria-label={`Status ${click.ref ?? click.code}`} value={click.status} disabled={busy}
                        onChange={(e) => { const s = e.target.value as Status; if (s === "closing") setClosing(true); else save(s, null); }}>
                        {(Object.keys(STATUS_LABEL) as Status[]).map((s) => <option key={s} value={s}>{STATUS_LABEL[s]}</option>)}
                    </select>
                )}
            </div>
        </div>
    );
}

function ManualForm({ onSaved, onError }: { onSaved: () => void; onError: (t: string) => void }) {
    const [date, setDate] = useState(todayJakarta());
    const [kind, setKind] = useState<"K" | "M">("K");
    const [code, setCode] = useState("");
    const [item, setItem] = useState("");
    const [value, setValue] = useState("");
    const [busy, setBusy] = useState(false);

    const submit = async (e: FormEvent) => {
        e.preventDefault();
        setBusy(true);
        const typed = code.toUpperCase().match(/[KM]-[A-Z]{2,20}/)?.[0];
        const at = date === todayJakarta() ? new Date().toISOString() : new Date(`${date}T12:00:00+07:00`).toISOString();
        const { error } = await db.from("wa_clicks").insert({
            is_manual: true, status: "closing", code: typed ?? `${kind}-MANUAL`, source: "tidak diketahui",
            item: item.trim() || null, order_value: parseRupiah(value), created_at: at, closed_at: at,
        });
        setBusy(false);
        if (error) return onError(`Gagal menyimpan: ${error.message}`);
        setCode(""); setItem(""); setValue("");
        onSaved();
    };

    return (
        <details className="adm-card adm-manual">
            <summary>Catat closing tanpa kode #</summary>
            <p className="adm-item-meta">Untuk closing lama, atau bila pembeli menghapus kode di pesannya.</p>
            <form onSubmit={submit}>
                <div className="adm-row">
                    <div className="adm-field"><label htmlFor="m-date">Tanggal</label>
                        <input id="m-date" type="date" required max={todayJakarta()} value={date} onChange={(e) => setDate(e.target.value)} /></div>
                    <div className="adm-field"><label htmlFor="m-kind">Jenis</label>
                        <select id="m-kind" value={kind} onChange={(e) => setKind(e.target.value as "K" | "M")}>
                            <option value="K">Pembeli produk</option><option value="M">Mitra baru</option>
                        </select></div>
                    <div className="adm-field"><label htmlFor="m-item">Produk / paket</label>
                        <input id="m-item" maxLength={120} value={item} onChange={(e) => setItem(e.target.value)} /></div>
                    <div className="adm-field"><label htmlFor="m-value">Nilai order (Rp)</label>
                        <input id="m-value" inputMode="numeric" placeholder="250000" value={value} onChange={(e) => setValue(e.target.value)} /></div>
                </div>
                <div className="adm-field"><label htmlFor="m-code">Kode di pesan, kalau ada</label>
                    <input id="m-code" placeholder="K-HERO" value={code} onChange={(e) => setCode(e.target.value)} /></div>
                <button type="submit" className="site-btn-wa" disabled={busy}>Simpan closing</button>
            </form>
        </details>
    );
}

export function LaporanTab() {
    const [days, setDays] = useState(30);
    const [report, setReport] = useState<Report | null>(null);
    const [clicks, setClicks] = useState<Click[] | null>(null);
    const [query, setQuery] = useState("");
    const [error, setError] = useState("");

    const loadReport = useCallback(async () => {
        const { data, error: err } = await db.rpc("laporan_katalog", { p_days: days });
        if (err) return setError(/laporan_katalog|schema cache/i.test(err.message) ? SETUP_HINT : `Gagal memuat laporan: ${err.message}`);
        setError("");
        setReport(data as Report);
    }, [days]);

    const loadClicks = useCallback(async () => {
        let q = db.from("wa_clicks").select(CLICK_COLUMNS).order("created_at", { ascending: false }).limit(50);
        const ref = query.toUpperCase().replace(/[^A-Z0-9]/g, "");
        if (ref) q = q.ilike("ref", `${ref}%`);
        const { data } = await q;
        setClicks((data ?? []) as Click[]);
    }, [query]);

    useEffect(() => { loadReport(); }, [loadReport]);
    useEffect(() => { const t = setTimeout(loadClicks, 250); return () => clearTimeout(t); }, [loadClicks]);

    if (error === SETUP_HINT) return <div className="adm-card">{SETUP_HINT}</div>;

    return (
        <div>
            <div className="adm-tabs" role="group" aria-label="Rentang waktu">
                {[7, 30, 90].map((d) => (
                    <button key={d} type="button" aria-pressed={days === d} className={`cfc-chip ${days === d ? "active" : ""}`} onClick={() => setDays(d)}>{d} hari</button>
                ))}
            </div>
            {error && <div className="adm-msg adm-msg-err" role="alert">{error}</div>}
            {!report ? !error && <p>Memuat…</p> : (
                <>
                    <div className="adm-stats">
                        <div className="adm-card"><span>Pengunjung</span><strong>{report.pengunjung}</strong></div>
                        <div className="adm-card"><span>Klik WhatsApp</span><strong>{report.klik}</strong><small>{persen(report.klik, report.pengunjung)} dari pengunjung</small></div>
                        <div className="adm-card"><span>Closing</span><strong>{report.closing}</strong><small>{report.closing_web} berkode ({persen(report.closing_web, report.klik)} dari klik) · {report.closing_mitra} mitra</small></div>
                        <div className="adm-card"><span>Omzet tercatat</span><strong>{rupiah(report.omzet)}</strong></div>
                    </div>
                    {report.klik < MIN_CLICKS && (
                        <p className="adm-item-meta adm-report-note">Klik WhatsApp masih di bawah {MIN_CLICKS}. Persentase belum bisa jadi dasar keputusan, pakai rentang 90 hari atau tunggu data bertambah.</p>
                    )}
                </>
            )}

            <h2 className="adm-report-h">Tandai closing</h2>
            <div className="adm-field">
                <label htmlFor="r-ref">Cari kode dari pesan WhatsApp</label>
                <input id="r-ref" placeholder="Contoh: 7F3KQ" autoCapitalize="characters" value={query} onChange={(e) => setQuery(e.target.value.split("#").pop()!.slice(0, 8))} />
                <small>Kode 5 huruf/angka setelah tanda # di akhir pesan, misalnya [K-HERO #7F3KQ].</small>
            </div>
            {clicks === null ? <p>Memuat…</p> : clicks.length === 0 ? (
                <div className="adm-card">{query ? "Kode tidak ditemukan. Catat lewat formulir di bawah." : "Belum ada klik WhatsApp yang tercatat."}</div>
            ) : (
                <div className="adm-list adm-click-list">
                    {clicks.map((c) => (
                        <ClickItem key={c.id} click={c} onError={setError}
                            onSaved={(n) => { setClicks((l) => l?.map((x) => (x.id === n.id ? n : x)) ?? null); loadReport(); }} />
                    ))}
                </div>
            )}
            <ManualForm onError={setError} onSaved={() => { loadReport(); loadClicks(); }} />

            {report && (
                <>
                    <h2 className="adm-report-h">Dari mana closing datang</h2>
                    <div className="adm-report-grid">
                        <Breakdown title="Sumber pengunjung" rows={report.sumber} visitors />
                        <Breakdown title="Halaman pertama dibuka" rows={report.halaman} visitors />
                        <Breakdown title="Tombol WhatsApp" rows={report.tombol} />
                        <Breakdown title="Produk / paket" rows={report.produk} />
                    </div>
                </>
            )}
        </div>
    );
}
