-- Ses tanıma deneme sayfası · sonuç tablosu
-- Supabase panelinde (English League projesi): SQL Editor → New query → bu dosyanın tamamını yapıştır → Run.
-- Öğrenciler yalnız ekleyebilir (isimsiz), okuyamaz. Sonuçları yalnız giriş yapmış öğretmen hesabı okur.

create table if not exists public.ses_testi (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  session_id text not null check (length(session_id) <= 40),
  item int not null check (item between 0 and 40),
  target text check (length(target) <= 200),
  target_is_error boolean,
  heard text check (length(heard) <= 300),
  alts jsonb,
  chosen text check (length(chosen) <= 200),
  ok boolean,
  score int,
  env text check (env in ('sessiz', 'gurultulu')),
  device text check (length(device) <= 30),
  browser text check (length(browser) <= 30),
  err text check (length(err) <= 40),
  ms int,
  attempt int,
  supported boolean
);

alter table public.ses_testi enable row level security;
drop policy if exists "herkes ekler" on public.ses_testi;
drop policy if exists "ogretmen okur" on public.ses_testi;
create policy "herkes ekler" on public.ses_testi for insert to anon, authenticated with check (true);
create policy "ogretmen okur" on public.ses_testi for select to authenticated using (true);
grant insert on public.ses_testi to anon, authenticated;
grant select on public.ses_testi to authenticated;
