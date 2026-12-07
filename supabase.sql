-- Pengatur Gaji: tabel data + keamanan per pengguna.
-- Jalankan sekali di Supabase: SQL Editor > New query > tempel semua > Run.

create table if not exists public.keuangan (
  user_id    uuid primary key references auth.users(id) on delete cascade,
  data       jsonb not null,
  updated_at timestamptz not null default now()
);

-- batasi ukuran data per pengguna (kira-kira 500 KB)
alter table public.keuangan drop constraint if exists keuangan_ukuran;
alter table public.keuangan add constraint keuangan_ukuran check (pg_column_size(data) < 500000);

-- Row Level Security: tiap pengguna hanya bisa melihat dan mengubah barisnya sendiri
alter table public.keuangan enable row level security;

drop policy if exists "baca data sendiri"  on public.keuangan;
drop policy if exists "buat data sendiri"  on public.keuangan;
drop policy if exists "ubah data sendiri"  on public.keuangan;
drop policy if exists "hapus data sendiri" on public.keuangan;

create policy "baca data sendiri"  on public.keuangan for select to authenticated using ((select auth.uid()) = user_id);
create policy "buat data sendiri"  on public.keuangan for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "ubah data sendiri"  on public.keuangan for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "hapus data sendiri" on public.keuangan for delete to authenticated using ((select auth.uid()) = user_id);

-- tamu (belum login) tidak punya akses sama sekali
revoke all on public.keuangan from anon;
grant select, insert, update, delete on public.keuangan to authenticated;

-- fungsi "Hapus akun": menghapus akun si pemanggil beserta datanya (cascade)
create or replace function public.hapus_akun()
returns void
language sql
security definer
set search_path = ''
as $$
  delete from auth.users where id = (select auth.uid());
$$;

revoke all on function public.hapus_akun() from public;
revoke all on function public.hapus_akun() from anon;
grant execute on function public.hapus_akun() to authenticated;
