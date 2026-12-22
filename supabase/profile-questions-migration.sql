-- Add optional profile question answers and the custom text field.
alter table public.profiles
  add column if not exists custom_answers jsonb not null default '{}'::jsonb;

drop function if exists public.list_public_profiles();

create function public.list_public_profiles()
returns table(
  id uuid,
  first_name text,
  last_name text,
  nickname text,
  bio text,
  custom_answers jsonb,
  community text,
  show_address boolean,
  show_phone boolean,
  address text,
  phone text,
  created_at timestamptz
)
language sql
stable
security definer
set search_path = public
as $$
  select
    p.id,
    p.first_name,
    p.last_name,
    p.nickname,
    p.bio,
    p.custom_answers,
    p.community,
    p.show_address,
    p.show_phone,
    case when p.show_address or p.id = auth.uid() then d.address else null end,
    case when p.show_phone or p.id = auth.uid() then d.phone else null end,
    p.created_at
  from public.profiles p
  left join public.profile_private d on d.user_id = p.id
  order by p.created_at desc;
$$;

revoke all on function public.list_public_profiles() from public;
grant execute on function public.list_public_profiles() to anon, authenticated;
