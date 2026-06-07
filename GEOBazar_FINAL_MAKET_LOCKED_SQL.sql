-- GeoBazar final minimum SQL
alter table public.listings add column if not exists latitude double precision;
alter table public.listings add column if not exists longitude double precision;
alter table public.listings add column if not exists address text;
alter table public.listings add column if not exists status text default 'active';
create table if not exists public.support_tickets (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  subject text,
  message text,
  status text default 'new',
  created_at timestamptz default now()
);
