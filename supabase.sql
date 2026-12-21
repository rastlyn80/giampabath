-- Leaderboard table for "Il bagno di Giampa".
-- Run this once in your Supabase project: SQL Editor -> New query -> paste -> Run.
create table if not exists public.scores (
  id bigint generated always as identity primary key,
  name text not null check (char_length(name) between 1 and 16),
  score integer not null check (score between 1 and 100000),
  created_at timestamptz not null default now()
);

alter table public.scores enable row level security;

-- Anyone with the game can read the leaderboard and add a score, but not change or delete one.
create policy "Anyone can read scores" on public.scores for select to anon using (true);
create policy "Anyone can add a score" on public.scores for insert to anon with check (true);
