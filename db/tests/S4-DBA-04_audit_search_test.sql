-- S4-DBA-04: audit log search. Run AFTER 0019.
-- HOW TO RUN: paste the WHOLE file in Supabase > SQL Editor > Run.
-- HOW TO READ THE RESULT: the editor ends with a red message that starts with
-- "TEST REPORT". That is NORMAL - it is how this test reports AND how it
-- undoes everything it did, so nothing is left in your database.
DO $test$
DECLARE
    t     RECORD;
    got   TEXT;
    rpt   TEXT := '';
    fails INT  := 0;
BEGIN
    FOR t IN
        SELECT * FROM (VALUES
            (1,  'set the acting user to auditor1', $q$SELECT set_app_user('auditor1')$q$, 'OK'),
            (2,  'create customer ZZ021 (-> ADD entry)', $q$INSERT INTO customer (custno,custname,address,payterm) VALUES ('ZZ021','TEST audit','x','COD')$q$, 'OK'),
            (3,  'edit it (-> EDIT entry)', $q$UPDATE customer SET address = 'y' WHERE custno = 'ZZ021'$q$, 'OK'),
            (4,  'soft-delete it (-> DELETE entry)', $q$UPDATE customer SET is_deleted = TRUE WHERE custno = 'ZZ021'$q$, 'OK'),
            (5,  'check: search by key finds exactly 3 entries (ADD, EDIT, DELETE)', $q$SELECT 1/count(*) FROM (SELECT 1) x WHERE (SELECT count(*) FROM audit_log_search(p_key => 'ZZ021')) = 3$q$, 'OK'),
            (6,  'check: filter action = delete finds 1 entry (case-insensitive)', $q$SELECT 1/count(*) FROM (SELECT 1) x WHERE (SELECT count(*) FROM audit_log_search(p_key => 'ZZ021', p_action => 'delete')) = 1$q$, 'OK'),
            (7,  'check: filter table + user finds the 3 entries', $q$SELECT 1/count(*) FROM (SELECT 1) x WHERE (SELECT count(*) FROM audit_log_search(p_table => 'customer', p_user => 'AUDITOR1', p_key => 'ZZ021')) = 3$q$, 'OK'),
            (8,  'check: a different table finds nothing', $q$SELECT 1/count(*) FROM (SELECT 1) x WHERE (SELECT count(*) FROM audit_log_search(p_table => 'product', p_key => 'ZZ021')) = 0$q$, 'OK'),
            (9,  'check: today (Manila) as from/to date includes them', $q$SELECT 1/count(*) FROM (SELECT 1) x WHERE (SELECT count(*) FROM audit_log_search(p_key => 'ZZ021', p_from => (now() AT TIME ZONE 'Asia/Manila')::date, p_to => (now() AT TIME ZONE 'Asia/Manila')::date)) = 3$q$, 'OK'),
            (10, 'check: a date range in the past finds nothing', $q$SELECT 1/count(*) FROM (SELECT 1) x WHERE (SELECT count(*) FROM audit_log_search(p_key => 'ZZ021', p_to => DATE '2020-01-01')) = 0$q$, 'OK'),
            (11, 'check: paging - limit 1 returns 1 row, newest first (DELETE)', $q$SELECT 1/count(*) FROM (SELECT 1) x WHERE (SELECT action FROM audit_log_search(p_key => 'ZZ021', p_limit => 1)) = 'DELETE'$q$, 'OK'),
            (12, 'check: offset 1 returns the next entry (EDIT)', $q$SELECT 1/count(*) FROM (SELECT 1) x WHERE (SELECT action FROM audit_log_search(p_key => 'ZZ021', p_limit => 1, p_offset => 1)) = 'EDIT'$q$, 'OK'),
            (13, 'check: audit_log never contains a password hash', $q$SELECT 1/count(*) FROM (SELECT 1) x WHERE NOT EXISTS (SELECT 1 FROM audit_log WHERE old_values::text LIKE '%password_hash%' OR new_values::text LIKE '%password_hash%')$q$, 'OK')
        ) AS v(n, label, stmt, expected)
        ORDER BY n
    LOOP
        got := 'OK';
        BEGIN
            EXECUTE t.stmt;
        EXCEPTION WHEN OTHERS THEN
            got := SQLSTATE;
        END;
        IF got = t.expected THEN
            rpt := rpt || E'\n  PASS  ' || lpad(t.n::text, 2) || '  ' || t.label;
        ELSE
            fails := fails + 1;
            rpt := rpt || E'\n  FAIL  ' || lpad(t.n::text, 2) || '  ' || t.label
                       || '  (expected ' || t.expected || ', got ' || got || ')';
        END IF;
    END LOOP;
    RAISE EXCEPTION E'TEST REPORT: % failed. (Everything was rolled back automatically.)%', fails, rpt;
END
$test$;
