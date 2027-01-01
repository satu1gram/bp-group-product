-- Tutup izin tulis publik dan baca "semua baris" di tabel testimoni.
-- Testimoni berstatus approved tetap bisa dibaca website.
-- Skrip impor (scripts/*-telegram.ts) kini memakai SUPABASE_SERVICE_ROLE_KEY.
-- SUDAH dijalankan di database produksi. Aman dijalankan ulang.
drop policy if exists "Anon can sync testimonials" on public.telegram_messages;
drop policy if exists "Anon can update testimonials" on public.telegram_messages;
drop policy if exists "anon_insert_testimoni" on public.telegram_messages;
drop policy if exists "anon_update_testimoni" on public.telegram_messages;
drop policy if exists "anon_select_all" on public.telegram_messages;
revoke insert, update, delete, truncate on public.telegram_messages from anon, authenticated;
