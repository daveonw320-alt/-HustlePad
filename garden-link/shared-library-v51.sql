-- V51 hosted migrations, combined for reference. Already applied to dedicated project.
create table public.hustlepad_shared_library (
 owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 device_id uuid not null,
 updated_at timestamptz not null default now(),
 payload jsonb not null,
 primary key(owner_id, device_id),
 constraint shared_library_packet check (
 jsonb_typeof(payload) = 'object' and payload->>'format' = 'hustlepad.shared-library'
 and payload->>'version' = '1' and jsonb_typeof(payload->'collections') = 'object'
 and (payload - array['format','version','collections']) = '{}'::jsonb
 and octet_length(payload::text) <= 4194304
 and ((payload->'collections') - array['stops','regions','atlas','ledger','outfits','news','library','connections','journal','honey','snapbook','sparks','radio','homes','fieldbooks','personalHoney','vault','market','adventures','films','departure','fleet','vehicleShots','garage','wallets','phoneInbox','picked','favorites','budget','hustlePlan']) = '{}'::jsonb
 ),
 constraint shared_library_required_fields check (payload ?& array['format','version','collections'] and (jsonb_typeof(payload->'collections') = 'object') is true and (payload->>'format' = 'hustlepad.shared-library') is true and (payload->>'version' = '1') is true)
);
alter table public.hustlepad_shared_library enable row level security;
revoke all on public.hustlepad_shared_library from public, anon, authenticated;
grant select, insert, update, delete on public.hustlepad_shared_library to authenticated;
create policy shared_library_owner_select on public.hustlepad_shared_library for select to authenticated using ((select auth.uid())=owner_id);
create policy shared_library_owner_insert on public.hustlepad_shared_library for insert to authenticated with check ((select auth.uid())=owner_id);
create policy shared_library_owner_update on public.hustlepad_shared_library for update to authenticated using ((select auth.uid())=owner_id) with check ((select auth.uid())=owner_id);
create policy shared_library_owner_delete on public.hustlepad_shared_library for delete to authenticated using ((select auth.uid())=owner_id);
