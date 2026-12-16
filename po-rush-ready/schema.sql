-- Run once in the Supabase SQL editor.
create table public.scores (
  id bigint generated always as identity primary key,
  name text not null check (char_length(btrim(name)) between 1 and 14),
  score int not null check (score between 0 and 1500 and score % 5 = 0),
  created_at timestamptz not null default now()
);
alter table public.scores enable row level security;
revoke all on public.scores from anon, authenticated;
grant select on public.scores to anon;
grant insert (name, score) on public.scores to anon;
-- Visitors can read and add scores. Nobody can edit or delete from the website.
create policy "read scores" on public.scores for select to anon using (true);
create policy "add scores" on public.scores for insert to anon with check (true);

-- Best score per player name
create view public.leaderboard with (security_invoker = on) as
  select distinct on (lower(btrim(name))) btrim(name) as name, score, created_at
  from public.scores
  order by lower(btrim(name)), score desc, created_at;
revoke all on public.leaderboard from anon, authenticated;
grant select on public.leaderboard to anon;
