-- Run once in Supabase: SQL Editor > New query > paste > Run.
-- One row per user holding that user's whole garage log.
create table if not exists public.garage (
  user_id uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.garage enable row level security;
-- Only the signed-in owner can read or write their row.
drop policy if exists "owner can read" on public.garage;
drop policy if exists "owner can write" on public.garage;
drop policy if exists "owner can update" on public.garage;
create policy "owner can read" on public.garage for select using (auth.uid() = user_id);
create policy "owner can write" on public.garage for insert with check (auth.uid() = user_id);
create policy "owner can update" on public.garage for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
