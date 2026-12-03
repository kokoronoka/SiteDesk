-- Site Desk database. Run once in Supabase: SQL Editor → New query → paste → Run.

create table if not exists public.docs (
  user_id    uuid not null default auth.uid() references auth.users (id) on delete cascade,
  collection text not null check (collection in ('sites', 'clients', 'invoices', 'settings')),
  id         text not null,
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, collection, id)
);

alter table public.docs enable row level security;

-- Newer Supabase projects give the API no table access by default, so grant it here.
-- Only signed-in users get access, and the policies below limit them to their own rows.
grant select, insert, update, delete on public.docs to authenticated;

-- Every signed-in user can only see and change their own rows.
create policy "docs: read own"   on public.docs for select to authenticated
  using (user_id = (select auth.uid()));
create policy "docs: insert own" on public.docs for insert to authenticated
  with check (user_id = (select auth.uid()));
create policy "docs: update own" on public.docs for update to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy "docs: delete own" on public.docs for delete to authenticated
  using (user_id = (select auth.uid()));
