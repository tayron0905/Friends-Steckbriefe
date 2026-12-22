-- Friends-Steckbriefe: run this entire file in the Supabase SQL Editor.
create extension if not exists pgcrypto;
create table if not exists public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 first_name text not null check (char_length(first_name) between 1 and 60),
 last_name text not null check (char_length(last_name) between 1 and 60),
 nickname text check (nickname is null or char_length(nickname)<=40),
 bio text check (bio is null or char_length(bio)<=500),
 community text not null default 'friends' check (community in ('friends','tiktok')),
 show_address boolean not null default false,
 show_phone boolean not null default false,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create table if not exists public.profile_private (
 user_id uuid primary key references public.profiles(id) on delete cascade,
 address text check (address is null or char_length(address)<=180),
 phone text check (phone is null or char_length(phone)<=40),
 updated_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
alter table public.profile_private enable row level security;
drop policy if exists "Authenticated users can view public profile fields" on public.profiles;
create policy "Authenticated users can view public profile fields" on public.profiles for select to authenticated using (true);
drop policy if exists "Users insert own profile" on public.profiles;
create policy "Users insert own profile" on public.profiles for insert to authenticated with check (auth.uid()=id);
drop policy if exists "Users update own profile" on public.profiles;
create policy "Users update own profile" on public.profiles for update to authenticated using (auth.uid()=id) with check (auth.uid()=id);
drop policy if exists "Users delete own profile" on public.profiles;
create policy "Users delete own profile" on public.profiles for delete to authenticated using (auth.uid()=id);
drop policy if exists "Users manage own private details" on public.profile_private;
create policy "Users manage own private details" on public.profile_private for all to authenticated using (auth.uid()=user_id) with check (auth.uid()=user_id);
-- Only this RPC can reveal private fields, and only when the owner opted in.
create or replace function public.list_public_profiles()
returns table(id uuid, first_name text, last_name text, nickname text, bio text, community text, show_address boolean, show_phone boolean, address text, phone text, created_at timestamptz)
language sql stable security definer set search_path=public
as $$
 select p.id,p.first_name,p.last_name,p.nickname,p.bio,p.community,p.show_address,p.show_phone,
 case when p.show_address or p.id=auth.uid() then d.address else null end,
 case when p.show_phone or p.id=auth.uid() then d.phone else null end,
 p.created_at
 from public.profiles p left join public.profile_private d on d.user_id=p.id
 where true
 order by p.created_at desc;
$$;
revoke all on function public.list_public_profiles() from public;
grant execute on function public.list_public_profiles() to anon, authenticated;
grant select,insert,update,delete on public.profiles to authenticated;
grant select,insert,update,delete on public.profile_private to authenticated;
