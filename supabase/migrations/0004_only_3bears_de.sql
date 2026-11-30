-- APPLIED 30.11.2026 ~10:36 CET by Claude in the Supabase SQL editor (Tim's go, security audit finding B1).
-- Same change: Email sign-up provider switched OFF in Auth → Sign In / Providers (Microsoft/Azure stays,
-- tenant 2b5a591b… only). Verified: POST /auth/v1/signup → 400 email_provider_disabled; tool loads for Tim.
-- Security audit 30.11.2026 (finding B1): only signed-in @3bears.de users may touch app data.
-- Adds ONE restrictive policy per RLS table in public. Restrictive policies are ANDed with the
-- existing permissive ones, so nothing a 3Bears user can do today changes; anyone else
-- (e.g. an account created via open email sign-up) gets no rows. service_role bypasses RLS.
do $$
declare t record;
begin
  for t in
    select c.relname from pg_class c join pg_namespace n on n.oid = c.relnamespace
    where n.nspname = 'public' and c.relkind = 'r' and c.relrowsecurity
  loop
    execute format('drop policy if exists only_3bears_de on public.%I', t.relname);
    execute format($p$create policy only_3bears_de on public.%I as restrictive for all to public
      using (lower(coalesce(auth.jwt()->>'email','')) like '%%@3bears.de')
      with check (lower(coalesce(auth.jwt()->>'email','')) like '%%@3bears.de')$p$, t.relname);
  end loop;
end $$;

-- check: every RLS table in public has the restrictive policy; tables without RLS listed
select c.relname as table_name, c.relrowsecurity as rls,
       exists (select 1 from pg_policies p where p.schemaname='public' and p.tablename=c.relname
               and p.policyname='only_3bears_de' and p.permissive='RESTRICTIVE') as only_3bears_de
from pg_class c join pg_namespace n on n.oid=c.relnamespace
where n.nspname='public' and c.relkind='r' order by 1;
