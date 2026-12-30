-- PHASE 2: EXECUTE ONLY AFTER SIGN-IN WORKS IN THE NEW FR/EN FRONTEND.
-- This closes anonymous business access. The old frontend will stop working.
-- SQL Editor role: postgres. Business data is NOT deleted or rewritten.
BEGIN;
SET LOCAL lock_timeout = '5s';
SET LOCAL statement_timeout = '60s';
SELECT pg_advisory_xact_lock(716235904);
DO $check$
DECLARE item record;
BEGIN
  IF NOT EXISTS (SELECT 1 FROM public.pw_workspace_access
    WHERE foyer_id='foyer_thomelet'
      AND user_id='5ee74282-b527-408a-8a5c-51df22fc50b1'::uuid AND role='owner') THEN
    RAISE EXCEPTION 'Expected owner assignment not found';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.pw_workspace_config WHERE foyer_id='foyer_thomelet') THEN
    RAISE EXCEPTION 'Workspace configuration is missing';
  END IF;
  IF to_regprocedure('public.pw_has_workspace_role(text,text[])') IS NULL THEN
    RAISE EXCEPTION 'Role helper is missing';
  END IF;
  FOR item IN SELECT tablename,policyname FROM pg_policies
    WHERE schemaname='public'
      AND tablename IN ('foyers','membres_humeurs','evenements','taches','courses','menus','famille_state')
  LOOP
    IF item.policyname <> item.tablename || '_all_access'
      AND item.policyname NOT IN (
        'pw_' || item.tablename || '_read',
        'pw_' || item.tablename || '_insert',
        'pw_' || item.tablename || '_update',
        'pw_' || item.tablename || '_delete'
      ) THEN
      RAISE EXCEPTION 'Unexpected policy %.% : review before cutover', item.tablename,item.policyname;
    END IF;
  END LOOP;
END;
$check$;

-- Remove only reviewed policies after the guard above. Never leave ALL true
-- alongside the new policies, since permissive policies are combined with OR.
DO $policies$
DECLARE item record;
BEGIN
  FOR item IN SELECT tablename,policyname FROM pg_policies
    WHERE schemaname='public'
      AND tablename IN ('foyers','membres_humeurs','evenements','taches','courses','menus','famille_state')
  LOOP
    EXECUTE format('DROP POLICY %I ON public.%I',item.policyname,item.tablename);
  END LOOP;
END;
$policies$;
ALTER TABLE public.foyers ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.foyers FROM PUBLIC, anon, authenticated;
GRANT SELECT ON TABLE public.foyers TO authenticated;
CREATE POLICY pw_foyers_read ON public.foyers FOR SELECT TO authenticated USING (public.pw_has_workspace_role(id, ARRAY['owner','editor','viewer']::text[]));
GRANT UPDATE ON TABLE public.foyers TO authenticated;
CREATE POLICY pw_foyers_update ON public.foyers FOR UPDATE TO authenticated USING (public.pw_has_workspace_role(id, ARRAY['owner']::text[])) WITH CHECK (public.pw_has_workspace_role(id, ARRAY['owner']::text[]));
ALTER TABLE public.membres_humeurs ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.membres_humeurs FROM PUBLIC, anon, authenticated;
GRANT SELECT ON TABLE public.membres_humeurs TO authenticated;
CREATE POLICY pw_membres_humeurs_read ON public.membres_humeurs FOR SELECT TO authenticated USING (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor','viewer']::text[]));
GRANT UPDATE ON TABLE public.membres_humeurs TO authenticated;
CREATE POLICY pw_membres_humeurs_update ON public.membres_humeurs FOR UPDATE TO authenticated USING (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor']::text[])) WITH CHECK (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor']::text[]));
GRANT INSERT, DELETE ON TABLE public.membres_humeurs TO authenticated;
CREATE POLICY pw_membres_humeurs_insert ON public.membres_humeurs FOR INSERT TO authenticated WITH CHECK (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor']::text[]));
CREATE POLICY pw_membres_humeurs_delete ON public.membres_humeurs FOR DELETE TO authenticated USING (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor']::text[]));
ALTER TABLE public.evenements ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.evenements FROM PUBLIC, anon, authenticated;
GRANT SELECT ON TABLE public.evenements TO authenticated;
CREATE POLICY pw_evenements_read ON public.evenements FOR SELECT TO authenticated USING (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor','viewer']::text[]));
GRANT UPDATE ON TABLE public.evenements TO authenticated;
CREATE POLICY pw_evenements_update ON public.evenements FOR UPDATE TO authenticated USING (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor']::text[])) WITH CHECK (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor']::text[]));
GRANT INSERT, DELETE ON TABLE public.evenements TO authenticated;
CREATE POLICY pw_evenements_insert ON public.evenements FOR INSERT TO authenticated WITH CHECK (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor']::text[]));
CREATE POLICY pw_evenements_delete ON public.evenements FOR DELETE TO authenticated USING (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor']::text[]));
ALTER TABLE public.taches ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.taches FROM PUBLIC, anon, authenticated;
GRANT SELECT ON TABLE public.taches TO authenticated;
CREATE POLICY pw_taches_read ON public.taches FOR SELECT TO authenticated USING (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor','viewer']::text[]));
GRANT UPDATE ON TABLE public.taches TO authenticated;
CREATE POLICY pw_taches_update ON public.taches FOR UPDATE TO authenticated USING (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor']::text[])) WITH CHECK (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor']::text[]));
GRANT INSERT, DELETE ON TABLE public.taches TO authenticated;
CREATE POLICY pw_taches_insert ON public.taches FOR INSERT TO authenticated WITH CHECK (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor']::text[]));
CREATE POLICY pw_taches_delete ON public.taches FOR DELETE TO authenticated USING (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor']::text[]));
ALTER TABLE public.courses ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.courses FROM PUBLIC, anon, authenticated;
GRANT SELECT ON TABLE public.courses TO authenticated;
CREATE POLICY pw_courses_read ON public.courses FOR SELECT TO authenticated USING (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor','viewer']::text[]));
GRANT UPDATE ON TABLE public.courses TO authenticated;
CREATE POLICY pw_courses_update ON public.courses FOR UPDATE TO authenticated USING (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor']::text[])) WITH CHECK (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor']::text[]));
GRANT INSERT, DELETE ON TABLE public.courses TO authenticated;
CREATE POLICY pw_courses_insert ON public.courses FOR INSERT TO authenticated WITH CHECK (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor']::text[]));
CREATE POLICY pw_courses_delete ON public.courses FOR DELETE TO authenticated USING (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor']::text[]));
ALTER TABLE public.menus ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.menus FROM PUBLIC, anon, authenticated;
GRANT SELECT ON TABLE public.menus TO authenticated;
CREATE POLICY pw_menus_read ON public.menus FOR SELECT TO authenticated USING (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor','viewer']::text[]));
GRANT UPDATE ON TABLE public.menus TO authenticated;
CREATE POLICY pw_menus_update ON public.menus FOR UPDATE TO authenticated USING (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor']::text[])) WITH CHECK (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor']::text[]));
GRANT INSERT, DELETE ON TABLE public.menus TO authenticated;
CREATE POLICY pw_menus_insert ON public.menus FOR INSERT TO authenticated WITH CHECK (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor']::text[]));
CREATE POLICY pw_menus_delete ON public.menus FOR DELETE TO authenticated USING (public.pw_has_workspace_role(foyer_id, ARRAY['owner','editor']::text[]));
ALTER TABLE public.famille_state ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.famille_state FROM PUBLIC, anon, authenticated;
GRANT SELECT ON TABLE public.famille_state TO authenticated;
CREATE POLICY pw_famille_state_read ON public.famille_state FOR SELECT TO authenticated USING (public.pw_has_workspace_role(id, ARRAY['owner','editor','viewer']::text[]));

NOTIFY pgrst, 'reload schema';
COMMIT;
SELECT jsonb_pretty(jsonb_build_object(
  'status','legacy_rls_cutover_complete',
  'old_frontend_supported',false,
  'legacy_json_mode','read_only',
  'next_step','Test owner login, CRUD and denial for anonymous/unassigned accounts'
)) AS cutover_result;
