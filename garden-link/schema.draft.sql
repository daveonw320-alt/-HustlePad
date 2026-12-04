-- Garden Link 2.0 / draft only. Not deployed or database-tested.
-- Run only in a dedicated test project after owner approval.
begin;
create table public.hustlepad_briefings (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  payload jsonb not null,
  constraint briefing_format check (
    jsonb_typeof(payload) = 'object' and
    payload->>'format' is not distinct from 'hustlepad.briefing' and
    payload->>'version' is not distinct from '1' and
    octet_length(payload::text) <= 750000 and
    case when jsonb_typeof(payload->'records') = 'array'
      then jsonb_array_length(payload->'records') between 1 and 50 else false end
  )
);
create table public.hustlepad_proposals (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  payload jsonb not null,
  constraint proposal_format check (
    jsonb_typeof(payload) = 'object' and
    payload->>'format' is not distinct from 'hustlepad.contribution' and
    payload->>'version' is not distinct from '1' and
    octet_length(payload::text) <= 750000 and
    case when jsonb_typeof(payload->'records') = 'array'
      then jsonb_array_length(payload->'records') between 1 and 50 else false end
  )
);
alter table public.hustlepad_briefings enable row level security;
alter table public.hustlepad_proposals enable row level security;
revoke all on public.hustlepad_briefings, public.hustlepad_proposals from public, anon, authenticated;
grant select, insert, delete on public.hustlepad_briefings, public.hustlepad_proposals to authenticated;
create policy briefing_read on public.hustlepad_briefings for select to authenticated using ((select auth.uid()) = owner_id);
create policy briefing_insert on public.hustlepad_briefings for insert to authenticated with check ((select auth.uid()) = owner_id);
create policy briefing_delete on public.hustlepad_briefings for delete to authenticated using ((select auth.uid()) = owner_id);
create policy proposal_read on public.hustlepad_proposals for select to authenticated using ((select auth.uid()) = owner_id);
create policy proposal_insert on public.hustlepad_proposals for insert to authenticated with check ((select auth.uid()) = owner_id);
create policy proposal_delete on public.hustlepad_proposals for delete to authenticated using ((select auth.uid()) = owner_id);
create index hustlepad_briefing_owner_idx on public.hustlepad_briefings(owner_id, created_at);
create index hustlepad_proposal_owner_idx on public.hustlepad_proposals(owner_id, created_at);
commit;
