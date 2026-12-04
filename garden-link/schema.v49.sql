begin;
create schema hustlepad_guard;
revoke all on schema hustlepad_guard from public, anon, authenticated;
grant usage on schema hustlepad_guard to authenticated;
create function hustlepad_guard.valid_packet(p jsonb, proposal boolean)
returns boolean language plpgsql immutable security invoker set search_path=pg_catalog as $$
declare r jsonb; d jsonb; kv record; item jsonb; allowed text[]; dep text; n text; ids text[]:=array[]::text[];
begin
 if jsonb_typeof(p) is distinct from 'object' or octet_length(p::text)>750000 or p->'version' is distinct from '1'::jsonb then return false; end if;
 if proposal then
  if p->>'format' is distinct from 'hustlepad.contribution' or p - array['format','version','id','source','records'] <> '{}'::jsonb or coalesce(p->>'id','') !~ '^[A-Za-z0-9._-]{1,80}$' or jsonb_typeof(p->'source') is distinct from 'string' or length(trim(p->>'source')) not between 1 and 120 then return false; end if;
 else
  if p->>'format' is distinct from 'hustlepad.briefing' or p - array['format','version','created','context','records'] <> '{}'::jsonb or jsonb_typeof(p->'created') is distinct from 'string' or length(p->>'created')>60 or jsonb_typeof(p->'context') is distinct from 'string' or length(p->>'context')>300 then return false; end if;
 end if;
 if jsonb_typeof(p->'records') is distinct from 'array' then return false; end if;
 if jsonb_array_length(p->'records') not between 1 and 50 then return false; end if;
 for r in select value from jsonb_array_elements(p->'records') loop
  if jsonb_typeof(r) is distinct from 'object' or jsonb_typeof(r->'data') is distinct from 'object' or jsonb_typeof(r->'department') is distinct from 'string' then return false; end if;
  dep:=r->>'department'; d:=r->'data';
  if proposal then
   if r-array['id','department','data'] <> '{}'::jsonb or coalesce(r->>'id','') !~ '^[A-Za-z0-9._-]{1,80}$' or (r->>'id')=any(ids) then return false; end if;
   ids:=array_append(ids,r->>'id');
   allowed:=case dep
    when 'news' then array['title','desk','author','tag','date','region','status','source','body','comment']
    when 'library' then array['title','type','author','location','date','region','excerpt','summary','punchline','analysis','note']
    when 'connections' then array['title','type','author','location','date','region','impression','summary','analysis','note']
    when 'outfits' then array['name','owner','occasion','jason','lucia','c1','c2','note','date','region']
    when 'journal' then array['title','tag','date','region','note']
    when 'honey' then array['title','type','status','place','date','region','note']
    when 'market' then array['title','tag','body','reply','date']
    when 'atlas' then array['title','type','region','date','note']
    when 'sparks' then array['title','type','region','date','note']
    when 'radio' then array['title','type','artist','station','collection','region','date','note']
    when 'stops' then array['name','title','category','area','emoji','regionId','note'] else null end;
   n:=case when dep in ('outfits','stops') then 'name' else 'title' end;
  else
   if r-array['department','data'] <> '{}'::jsonb then return false; end if;
   allowed:=case dep
    when 'stops' then array['title','category','area','note','regionId','pickups']
    when 'atlas' then array['title','type','region','date','note']
    when 'ledger' then array['title','owner','amount','region','date','effort','note']
    when 'outfits' then array['title','owner','occasion','jason','lucia','c1','c2','note','region','date']
    when 'news' then array['title','desk','status','date','region','body','source','comment']
    when 'library' then array['title','type','author','location','region','date','summary','excerpt','analysis','note']
    when 'connections' then array['title','type','region','date','summary','impression','note']
    when 'journal' then array['title','tag','date','region','note']
    when 'honey' then array['title','type','status','date','region','place','note']
    when 'snapbook' then array['title','type','date','region','note']
    when 'sparks' then array['title','type','date','region','note']
    when 'radio' then array['title','type','artist','station','collection','region','date','note']
    when 'homes' then array['title','place','region','date','note']
    when 'fieldbooks' then array['title','kind','subject','type','region','date','note','classification'] else null end;
   n:='title';
  end if;
  if allowed is null or jsonb_typeof(d->n) is distinct from 'string' or length(trim(d->>n)) not between 1 and 200 then return false; end if;
  for kv in select * from jsonb_each(d) loop
   if not kv.key=any(allowed) then return false; end if;
   if not proposal and dep='ledger' and kv.key='amount' then
    if jsonb_typeof(kv.value) not in ('number','null') then return false; end if;
    if jsonb_typeof(kv.value)='number' and (kv.value::text::numeric<0 or kv.value::text::numeric>1000000000000) then return false; end if;
   elsif not proposal and dep='stops' and kv.key='pickups' then
    if jsonb_typeof(kv.value) is distinct from 'array' then return false; end if;
    if jsonb_array_length(kv.value)>100 then return false; end if;
    for item in select value from jsonb_array_elements(kv.value) loop
     if jsonb_typeof(item) is distinct from 'object' or item-array['name','price','note'] <> '{}'::jsonb or jsonb_typeof(item->'name') is distinct from 'string' or jsonb_typeof(item->'note') is distinct from 'string' or length(item->>'name')>200 or length(item->>'note')>12000 or coalesce(jsonb_typeof(item->'price'),'missing') not in ('number','null') then return false; end if;
     if jsonb_typeof(item->'price')='number' and ((item->>'price')::numeric<0 or (item->>'price')::numeric>1000000000000) then return false; end if;
    end loop;
   elsif jsonb_typeof(kv.value) is distinct from 'string' or length(kv.value#>>'{}')>12000 then return false;
   end if;
  end loop;
  if dep='fieldbooks' and coalesce(d->>'kind','') not in ('taste','wild','couple','guests') then return false; end if;
  if dep='fieldbooks' and d->>'kind'='guests' and d->>'classification' is distinct from 'Original iRealm fiction' then return false; end if;
 end loop;
 return true;
exception when others then return false;
end $$;
revoke all on function hustlepad_guard.valid_packet(jsonb,boolean) from public,anon,authenticated;
grant execute on function hustlepad_guard.valid_packet(jsonb,boolean) to authenticated;
create table public.hustlepad_briefings(id uuid primary key default gen_random_uuid(), owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade, created_at timestamptz not null default now(), payload jsonb not null check(hustlepad_guard.valid_packet(payload,false)));
create table public.hustlepad_proposals(id uuid primary key default gen_random_uuid(), owner_id uuid not null references auth.users(id) on delete cascade, created_at timestamptz not null default now(), payload jsonb not null check(hustlepad_guard.valid_packet(payload,true)));
alter table public.hustlepad_briefings enable row level security;
alter table public.hustlepad_proposals enable row level security;
revoke all on public.hustlepad_briefings,public.hustlepad_proposals from public,anon,authenticated;
grant select,delete on public.hustlepad_briefings,public.hustlepad_proposals to authenticated;
grant insert(id,payload) on public.hustlepad_briefings to authenticated;
create policy owner_briefing_read on public.hustlepad_briefings for select to authenticated using((select auth.uid())=owner_id);
create policy owner_briefing_insert on public.hustlepad_briefings for insert to authenticated with check((select auth.uid())=owner_id);
create policy owner_briefing_delete on public.hustlepad_briefings for delete to authenticated using((select auth.uid())=owner_id);
create policy owner_proposal_read on public.hustlepad_proposals for select to authenticated using((select auth.uid())=owner_id);
create policy owner_proposal_delete on public.hustlepad_proposals for delete to authenticated using((select auth.uid())=owner_id);
create index hustlepad_briefing_owner_idx on public.hustlepad_briefings(owner_id,created_at);
create index hustlepad_proposal_owner_idx on public.hustlepad_proposals(owner_id,created_at);
commit;