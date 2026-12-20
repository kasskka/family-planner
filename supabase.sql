-- Run this once in Supabase: SQL Editor > New query > paste > Run
create table if not exists public.plans (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz default now()
);
alter table public.plans enable row level security;
-- Anyone with the website link can read, add, edit and delete plans (no private info is stored).
create policy "family read"   on public.plans for select using (true);
create policy "family add"    on public.plans for insert with check (true);
create policy "family edit"   on public.plans for update using (true);
create policy "family delete" on public.plans for delete using (true);
-- Newer Supabase projects also need this so the website can use the table:
grant select, insert, update, delete on public.plans to anon;
