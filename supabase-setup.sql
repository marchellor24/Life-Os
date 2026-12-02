-- LIFE OS shared cloud storage
-- Run this entire script in Supabase Dashboard > SQL Editor > New query.
create table if not exists public.life_os_records (
  user_id uuid not null references auth.users(id) on delete cascade,
  collection text not null check (collection in ('tasks','expenses','clients','habits')),
  record_id text not null,
  payload jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, collection, record_id)
);
alter table public.life_os_records enable row level security;
drop policy if exists "Users can read their own LIFE OS records" on public.life_os_records;
drop policy if exists "Users can insert their own LIFE OS records" on public.life_os_records;
drop policy if exists "Users can update their own LIFE OS records" on public.life_os_records;
drop policy if exists "Users can delete their own LIFE OS records" on public.life_os_records;
create policy "Users can read their own LIFE OS records"
on public.life_os_records for select to authenticated
using (auth.uid() = user_id);
create policy "Users can insert their own LIFE OS records"
on public.life_os_records for insert to authenticated
with check (auth.uid() = user_id);
create policy "Users can update their own LIFE OS records"
on public.life_os_records for update to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);
create policy "Users can delete their own LIFE OS records"
on public.life_os_records for delete to authenticated
using (auth.uid() = user_id);
