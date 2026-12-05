-- Mellow Digitals Portfolio: Supabase schema and secure access policies
create extension if not exists pgcrypto;

create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

create table if not exists public.demos (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text not null,
  video_url text not null,
  thumbnail_url text,
  resolution text not null default 'Full HD',
  description text,
  featured boolean not null default false,
  published boolean not null default false,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.admin_users enable row level security;
alter table public.demos enable row level security;

-- Security-definer helper avoids policy recursion on admin_users.
create or replace function public.is_mellow_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1 from public.admin_users
    where user_id = auth.uid()
  );
$$;

revoke all on function public.is_mellow_admin() from public;
grant execute on function public.is_mellow_admin() to authenticated;

-- Public visitors can only read published demos.
drop policy if exists "Public can read published demos" on public.demos;
create policy "Public can read published demos"
on public.demos for select
to anon, authenticated
using (published = true or public.is_mellow_admin());

drop policy if exists "Admins can insert demos" on public.demos;
create policy "Admins can insert demos"
on public.demos for insert
to authenticated
with check (public.is_mellow_admin());

drop policy if exists "Admins can update demos" on public.demos;
create policy "Admins can update demos"
on public.demos for update
to authenticated
using (public.is_mellow_admin())
with check (public.is_mellow_admin());

drop policy if exists "Admins can delete demos" on public.demos;
create policy "Admins can delete demos"
on public.demos for delete
to authenticated
using (public.is_mellow_admin());

-- Only admins can see the admin list. No public insert/update/delete.
drop policy if exists "Admins can read admin list" on public.admin_users;
create policy "Admins can read admin list"
on public.admin_users for select
to authenticated
using (public.is_mellow_admin());

grant select on public.demos to anon, authenticated;
grant insert, update, delete on public.demos to authenticated;
grant select on public.admin_users to authenticated;
