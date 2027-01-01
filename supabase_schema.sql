-- شغّل هذا الكود في Supabase -> SQL Editor -> Run
create table if not exists public.app_categories (
  id bigserial primary key,
  name text unique not null,
  type text not null default 'متغير',
  budget numeric not null default 0,
  created_at timestamptz default now()
);

create table if not exists public.app_expenses (
  id bigint primary key,
  date date not null,
  cat text not null,
  dept text,
  pay text,
  amt numeric not null default 0,
  desc_text text not null,
  ref_no text,
  beneficiary text,
  created_at timestamptz default now()
);

create table if not exists public.app_incomes (
  id bigint primary key,
  date date not null,
  src text not null,
  pay text,
  amt numeric not null default 0,
  note text,
  created_at timestamptz default now()
);

alter table public.app_categories enable row level security;
alter table public.app_expenses enable row level security;
alter table public.app_incomes enable row level security;

drop policy if exists "allow_all_categories" on public.app_categories;
create policy "allow_all_categories" on public.app_categories for all using (true) with check (true);

drop policy if exists "allow_all_expenses" on public.app_expenses;
create policy "allow_all_expenses" on public.app_expenses for all using (true) with check (true);

drop policy if exists "allow_all_incomes" on public.app_incomes;
create policy "allow_all_incomes" on public.app_incomes for all using (true) with check (true);
