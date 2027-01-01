-- ============================================================
-- Laporan: pengunjung → klik WhatsApp → closing
-- Jalankan di Supabase → SQL Editor (setelah 20261108_catatan_tila_promo.sql).
-- Aman dijalankan ulang. Tidak menyimpan nama, nomor HP, IP, atau isi pesan pengunjung.
-- ============================================================

-- Satu baris per kunjungan (id acak dibuat di browser, hilang saat tab ditutup)
create table if not exists public.site_visits (
  id uuid primary key,
  source text not null default 'langsung' check (char_length(source) between 1 and 60),
  campaign text check (char_length(campaign) <= 80),
  landing_path text not null check (landing_path like '/%' and char_length(landing_path) <= 160),
  device text not null default 'hp' check (device in ('hp', 'desktop')),
  created_at timestamptz not null default now()
);
create index if not exists site_visits_created_idx on public.site_visits (created_at desc);

-- Satu baris per klik tombol WhatsApp. `ref` = kode unik di akhir pesan, mis. [K-HERO #7F3KQ]
create table if not exists public.wa_clicks (
  id uuid primary key default gen_random_uuid(),
  visit_id uuid,
  ref text check (ref ~ '^[2-9A-HJ-NP-Z]{5}$'),
  code text not null check (code ~ '^[KM]-[A-Z]{2,20}$'),
  item text check (char_length(item) <= 120),
  page_path text check (char_length(page_path) <= 160),
  source text not null default 'langsung' check (char_length(source) between 1 and 60),
  landing_path text check (char_length(landing_path) <= 160),
  is_manual boolean not null default false,
  status text not null default 'klik' check (status in ('klik', 'chat', 'closing', 'batal')),
  order_value bigint check (order_value between 0 and 1000000000),
  note text check (char_length(note) <= 300),
  closed_at timestamptz,
  created_at timestamptz not null default now()
);
create index if not exists wa_clicks_created_idx on public.wa_clicks (created_at desc);
create index if not exists wa_clicks_ref_idx on public.wa_clicks (ref);

alter table public.site_visits enable row level security;
alter table public.wa_clicks enable row level security;

-- Pengunjung hanya boleh menambah data mentah; hanya admin yang membaca dan mengubah
drop policy if exists "site_visits_public_insert" on public.site_visits;
create policy "site_visits_public_insert" on public.site_visits
  for insert to anon, authenticated
  with check (created_at between now() - interval '5 minutes' and now() + interval '5 minutes');
drop policy if exists "site_visits_admin_select" on public.site_visits;
create policy "site_visits_admin_select" on public.site_visits
  for select to authenticated using (public.is_admin());

drop policy if exists "wa_clicks_public_insert" on public.wa_clicks;
create policy "wa_clicks_public_insert" on public.wa_clicks
  for insert to anon, authenticated
  with check (status = 'klik' and not is_manual and ref is not null and visit_id is not null
    and order_value is null and note is null and closed_at is null
    and created_at between now() - interval '5 minutes' and now() + interval '5 minutes');
drop policy if exists "wa_clicks_admin_all" on public.wa_clicks;
create policy "wa_clicks_admin_all" on public.wa_clicks
  for all to authenticated using (public.is_admin()) with check (public.is_admin());

grant insert on public.site_visits, public.wa_clicks to anon, authenticated;
grant select on public.site_visits to authenticated;
grant select, update, delete on public.wa_clicks to authenticated;

-- Ringkasan untuk /admin → Laporan. Closing dihitung pada tanggal KLIK-nya, sehingga
-- pengunjung, klik, dan closing selalu berasal dari kelompok orang yang sama.
create or replace function public.laporan_katalog(p_days int default 30)
returns jsonb
language sql
stable
security invoker
set search_path = public
as $$
  with batas as (
    select (date_trunc('day', now() at time zone 'Asia/Jakarta') - make_interval(days => greatest(p_days, 1) - 1))
           at time zone 'Asia/Jakarta' as mulai
  ),
  v as (select s.* from site_visits s, batas where s.created_at >= batas.mulai),
  c as (select w.* from wa_clicks w, batas where w.created_at >= batas.mulai),
  sumber as (
    select source as nama,
      (select count(*) from v where v.source = x.source) as pengunjung,
      (select count(distinct visit_id) from c where c.source = x.source and not is_manual) as klik,
      (select count(*) from c where c.source = x.source and status = 'closing') as closing,
      (select coalesce(sum(order_value), 0) from c where c.source = x.source and status = 'closing') as omzet
    from (select source from v union select source from c) x
  ),
  halaman as (
    select landing_path as nama,
      (select count(*) from v where v.landing_path = x.landing_path) as pengunjung,
      (select count(distinct visit_id) from c where c.landing_path = x.landing_path and not is_manual) as klik,
      (select count(*) from c where c.landing_path = x.landing_path and status = 'closing') as closing,
      (select coalesce(sum(order_value), 0) from c where c.landing_path = x.landing_path and status = 'closing') as omzet
    from (select landing_path from v union select landing_path from c where landing_path is not null) x
  ),
  tombol as (
    select code as nama, null::bigint as pengunjung,
      count(distinct visit_id) filter (where not is_manual) as klik,
      count(*) filter (where status = 'closing') as closing,
      coalesce(sum(order_value) filter (where status = 'closing'), 0) as omzet
    from c group by code
  ),
  produk as (
    select item as nama, null::bigint as pengunjung,
      count(distinct visit_id) filter (where not is_manual) as klik,
      count(*) filter (where status = 'closing') as closing,
      coalesce(sum(order_value) filter (where status = 'closing'), 0) as omzet
    from c where item is not null group by item
  )
  select jsonb_build_object(
    'pengunjung', (select count(*) from v),
    'klik', (select count(distinct visit_id) from c where not is_manual),
    'closing', (select count(*) from c where status = 'closing'),
    'closing_mitra', (select count(*) from c where status = 'closing' and code like 'M-%'),
    'closing_web', (select count(*) from c where status = 'closing' and not is_manual),
    'omzet', (select coalesce(sum(order_value), 0) from c where status = 'closing'),
    'sumber', (select coalesce(jsonb_agg(to_jsonb(t)), '[]') from (select * from sumber order by closing desc, klik desc, pengunjung desc limit 10) t),
    'halaman', (select coalesce(jsonb_agg(to_jsonb(t)), '[]') from (select * from halaman order by closing desc, klik desc, pengunjung desc limit 10) t),
    'tombol', (select coalesce(jsonb_agg(to_jsonb(t)), '[]') from (select * from tombol order by closing desc, klik desc limit 12) t),
    'produk', (select coalesce(jsonb_agg(to_jsonb(t)), '[]') from (select * from produk order by closing desc, klik desc limit 10) t)
  );
$$;
revoke all on function public.laporan_katalog(int) from public, anon;
grant execute on function public.laporan_katalog(int) to authenticated;
