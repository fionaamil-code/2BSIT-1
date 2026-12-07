-- =====================================================================
-- 0019_audit_log_search.sql            Task: S4-DBA-04
-- Audit log query with filters, for the Superadmin audit viewer.
--   audit_log_search(table, action, user, record key, from date, to date, limit, offset)
-- Every filter is optional (NULL = no filter).  Newest entries first.
--   p_table   exact table name, e.g. 'customer', 'user_permission' (= rights changes)
--   p_action  ADD / EDIT / DELETE / RESTORE
--   p_user    part of the user name or e-mail   (case-insensitive)
--   p_key     part of the record key            (case-insensitive), e.g. 'C0001'
--   p_from / p_to   DATES in Manila time, both days included
--   p_limit / p_offset   paging (default: first 100 rows)
-- Also adds two indexes so the viewer stays fast as the log grows.
-- Run AFTER 0018.
-- =====================================================================

CREATE INDEX IF NOT EXISTS audit_log_table_at_idx ON audit_log (table_name, action_at DESC);
CREATE INDEX IF NOT EXISTS audit_log_at_idx       ON audit_log (action_at DESC);
CREATE INDEX IF NOT EXISTS audit_log_by_idx       ON audit_log (action_by);

CREATE OR REPLACE FUNCTION audit_log_search(
    p_table  TEXT DEFAULT NULL,
    p_action TEXT DEFAULT NULL,
    p_user   TEXT DEFAULT NULL,
    p_key    TEXT DEFAULT NULL,
    p_from   DATE DEFAULT NULL,
    p_to     DATE DEFAULT NULL,
    p_limit  INT  DEFAULT 100,
    p_offset INT  DEFAULT 0
) RETURNS TABLE (audit_id BIGINT, table_name TEXT, action TEXT, record_key TEXT,
                 action_by TEXT, action_at TIMESTAMPTZ, old_values JSONB, new_values JSONB)
LANGUAGE sql STABLE AS $$
    SELECT a.audit_id, a.table_name::text, a.action::text, a.record_key::text,
           a.action_by::text, a.action_at, a.old_values, a.new_values
      FROM audit_log a
     WHERE (p_table  IS NULL OR a.table_name = p_table)
       AND (p_action IS NULL OR a.action = upper(p_action))
       AND (p_user   IS NULL OR a.action_by  ILIKE '%' || p_user || '%')
       AND (p_key    IS NULL OR a.record_key ILIKE '%' || p_key  || '%')
       AND (p_from   IS NULL OR a.action_at >= (p_from::timestamp AT TIME ZONE 'Asia/Manila'))
       AND (p_to     IS NULL OR a.action_at <  ((p_to + 1)::timestamp AT TIME ZONE 'Asia/Manila'))
     ORDER BY a.audit_id DESC
     LIMIT p_limit OFFSET p_offset;
$$;


-- Try it (one statement at a time):
--   SELECT audit_id, table_name, action, record_key, action_by, action_at FROM audit_log_search();
--   SELECT * FROM audit_log_search(p_table => 'customer', p_action => 'DELETE');
--   SELECT * FROM audit_log_search(p_table => 'user_permission');           -- rights changes
--   SELECT * FROM audit_log_search(p_user => 'demo', p_from => CURRENT_DATE);
--   SELECT * FROM audit_log_search(p_key => 'C0001', p_limit => 20, p_offset => 20);   -- page 2
-- PRIVACY: old_values / new_values hold salaries and birth dates. Only a Superadmin may
-- call this - the SERVER must check the role (password_hash is never written to audit_log).
-- Test: tests/S4-DBA-04_audit_search_test.sql
