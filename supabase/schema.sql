-- NEXFORM AI: initial account/family schema
-- Run this file in Supabase SQL Editor. Review before running in production.
-- All browser-facing tables use RLS. Never expose service_role credentials.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  created_at timestamptz not null default now()
);

create table if not exists public.family_links (
  id uuid primary key default gen_random_uuid(),
  parent_user_id uuid not null references auth.users(id) on delete cascade,
  child_user_id uuid not null references auth.users(id) on delete cascade,
  status text not null default 'pending' check (status in ('pending','active','revoked')),
  created_at timestamptz not null default now(),
  confirmed_at timestamptz,
  constraint family_links_not_self check (parent_user_id <> child_user_id),
  constraint family_links_pair_unique unique (parent_user_id, child_user_id)
);

create index if not exists family_links_parent_status_idx
  on public.family_links(parent_user_id, status);
create index if not exists family_links_child_status_idx
  on public.family_links(child_user_id, status);

alter table public.profiles enable row level security;
alter table public.family_links enable row level security;

drop policy if exists "profiles_read_own" on public.profiles;
create policy "profiles_read_own" on public.profiles
  for select to authenticated using (user_id = (select auth.uid()));
drop policy if exists "profiles_insert_own" on public.profiles;
create policy "profiles_insert_own" on public.profiles
  for insert to authenticated with check (user_id = (select auth.uid()));
drop policy if exists "profiles_update_own" on public.profiles;
create policy "profiles_update_own" on public.profiles
  for update to authenticated using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));

-- Users can view only links where they are one of the two participants.
drop policy if exists "family_links_read_participant" on public.family_links;
create policy "family_links_read_participant" on public.family_links
  for select to authenticated
  using (parent_user_id = (select auth.uid()) or child_user_id = (select auth.uid()));

-- A parent may create a pending invitation, with a hard maximum of two
-- non-revoked child links. The trigger enforces this on the database.
create or replace function public.enforce_parent_child_limit()
returns trigger language plpgsql security definer
set search_path = ''
as $$
declare link_count integer;
begin
  if new.parent_user_id <> auth.uid() then
    raise exception 'Only the signed-in parent can create an invitation';
  end if;
  if new.status <> 'pending' then
    raise exception 'New family links must start pending';
  end if;
  select count(*) into link_count
  from public.family_links
  where parent_user_id = new.parent_user_id and status in ('pending','active')
    and id <> coalesce(new.id, '00000000-0000-0000-0000-000000000000'::uuid);
  if link_count >= 2 then
    raise exception 'A parent can link at most two child accounts';
  end if;
  return new;
end;
$$;

drop trigger if exists family_link_limit_before_insert on public.family_links;
create trigger family_link_limit_before_insert
before insert on public.family_links
for each row execute function public.enforce_parent_child_limit();

-- A child can confirm their own pending link. Either participant can revoke.
drop policy if exists "family_links_parent_invite" on public.family_links;
create policy "family_links_parent_invite" on public.family_links
  for insert to authenticated
  with check (parent_user_id = (select auth.uid()) and status = 'pending');
drop policy if exists "family_links_child_confirm_or_revoke" on public.family_links;
create policy "family_links_child_confirm_or_revoke" on public.family_links
  for update to authenticated
  using (parent_user_id = (select auth.uid()) or child_user_id = (select auth.uid()))
  with check (
    (parent_user_id = (select auth.uid()) and status = 'revoked')
    or
    (child_user_id = (select auth.uid()) and status in ('active','revoked'))
  );

-- IMPORTANT:
-- * This is only the first database foundation, not a complete parental-control system.
-- * Do not store passwords or private email contents here.
-- * The two-child limit is database-enforced; device-account limits require a trusted
--   server/Edge Function and abuse-resistant device verification. Browser fingerprints
--   alone cannot guarantee a unique physical device.
-- * Configure email confirmation and password/reset settings in Supabase Auth.
-- * Add audited server-side functions before enabling payment approvals, balances,
--   usage enforcement, admin privileges, or production use.
