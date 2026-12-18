-- Run this once in Supabase: SQL Editor > New query > Run
create table if not exists smartspend_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table smartspend_data enable row level security;
create policy "users read own data" on smartspend_data for select using (auth.uid() = user_id);
create policy "users insert own data" on smartspend_data for insert with check (auth.uid() = user_id);
create policy "users update own data" on smartspend_data for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
