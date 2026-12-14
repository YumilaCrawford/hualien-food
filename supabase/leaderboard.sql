-- 七星潭疊石頭排行榜。在 Supabase 的 SQL Editor 貼上整段後按 Run，只要做一次。
create table if not exists public.stone_scores (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  name text not null check (char_length(name) between 1 and 12 and name !~ '[<>&"]'),
  score int not null check (score between 1 and 200)
);
create index if not exists stone_scores_score_idx on public.stone_scores (score desc, created_at);
alter table public.stone_scores enable row level security;
grant select, insert on public.stone_scores to anon;
drop policy if exists "anyone can read scores" on public.stone_scores;
create policy "anyone can read scores" on public.stone_scores for select to anon using (true);
drop policy if exists "anyone can add a score" on public.stone_scores;
create policy "anyone can add a score" on public.stone_scores for insert to anon with check (true);
