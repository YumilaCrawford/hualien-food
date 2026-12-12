-- 店家資訊回報用的資料表。在 Supabase 的 SQL Editor 貼上整段後按 Run，只要做一次。
-- 訪客只能「送出」回報，不能看到別人的回報；站長在 Table Editor 的 feedback 表裡看。
create table if not exists public.feedback (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  kind text not null check (kind in ('wrong','closed','changed','newshop','other')),
  shop_id int,
  shop_name text check (char_length(shop_name) <= 80),
  message text not null check (char_length(message) between 2 and 500),
  contact text check (char_length(contact) <= 100)
);
alter table public.feedback enable row level security;
grant insert on public.feedback to anon;
drop policy if exists "anyone can send feedback" on public.feedback;
create policy "anyone can send feedback" on public.feedback for insert to anon with check (true);
