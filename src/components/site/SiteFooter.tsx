import { Link } from "react-router";
import { MARKETPLACES } from "@/data/marketplace";

export function SiteFooter() {
    return (
        <footer>
            <div className="logo-text">
                <img src="/images/qm-logo-300.webp" width={152} height={50} alt="Quantum Millionaire"
                    style={{ height: '50px', width: 'auto', marginBottom: '12px' }} />
            </div>
            <div className="site-footer-links">
                <Link to="/">Beranda</Link>
                <a href="/#produk">Produk</a>
                <Link to="/kebutuhan">Sesuai Kebutuhan</Link>
                <Link to="/british-propolis-malang">British Propolis Malang</Link>
                <Link to="/artikel">Catatan Tila</Link>
                <Link to="/promo">Promo</Link>
                <Link to="/mitra">Jadi Mitra</Link>
                <Link to="/panduan-bisnis">Panduan Bisnis Gratis</Link>
                {MARKETPLACES.map((m) => (
                    <a key={m.key} href={m.url} target="_blank" rel="noopener noreferrer">Toko {m.name}</a>
                ))}
            </div>
            <p style={{ fontSize: '14px', lineHeight: '1.6', color: 'var(--text-muted)' }}>
                Mbak Tila · Mitra British Propolis, Malang<br />
                Bagian dari Komunitas Bisnis Quantum Millionaire<br />
                © {new Date().getFullYear()} Katalog British Propolis
            </p>
            <p className="site-footer-privacy">
                Situs ini mencatat statistik kunjungan dan klik tombol untuk perbaikan layanan. Statistik ini tidak memuat nama, nomor, atau isi chat Anda.
            </p>
        </footer>
    );
}
