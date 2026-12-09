-- S3-DBA-02: job history validation. Run AFTER 0012.
-- HOW TO RUN: paste the WHOLE file in Supabase > SQL Editor > Run.
-- HOW TO READ THE RESULT: the editor ends with a red message that starts with
-- "TEST REPORT". That is NORMAL - it is how this test reports AND how it
-- undoes everything it did, so nothing is left in your database.
--   PASS = good.   FAIL = problem.
DO $test$
DECLARE
    t     RECORD;
    got   TEXT;
    rpt   TEXT := '';
    fails INT  := 0;
BEGIN
    FOR t IN
        SELECT * FROM (VALUES
            (1,  'create throw-away employee ZZ001', $q$INSERT INTO employee (empno,lastname,firstname,gender,birthdate,hiredate) VALUES ('ZZ001','TEST','One','M','1990-01-01','2020-01-01')$q$, 'OK'),
            (2,  'add history row A: PR1 on 2026-01-01', $q$INSERT INTO jobhistory (empno,jobcode,effdate,salary,deptcode) VALUES ('ZZ001','PR1','2026-01-01',1000,'IT')$q$, 'OK'),
            (3,  'same employee + same date + DIFFERENT job -> blocked', $q$INSERT INTO jobhistory (empno,jobcode,effdate,salary,deptcode) VALUES ('ZZ001','PR2','2026-01-01',1100,'IT')$q$, '23505'),
            (4,  'same employee + same date + same job -> blocked', $q$INSERT INTO jobhistory (empno,jobcode,effdate,salary,deptcode) VALUES ('ZZ001','PR1','2026-01-01',1100,'IT')$q$, '23505'),
            (5,  'same employee, DIFFERENT date -> allowed', $q$INSERT INTO jobhistory (empno,jobcode,effdate,salary,deptcode) VALUES ('ZZ001','PR2','2026-06-01',1200,'IT')$q$, 'OK'),
            (6,  'soft-delete row A', $q$UPDATE jobhistory SET is_deleted = TRUE WHERE empno='ZZ001' AND jobcode='PR1' AND effdate='2026-01-01'$q$, 'OK'),
            (7,  'deleted date is free again -> new row on 2026-01-01 allowed', $q$INSERT INTO jobhistory (empno,jobcode,effdate,salary,deptcode) VALUES ('ZZ001','PR2','2026-01-01',1100,'IT')$q$, 'OK'),
            (8,  'restoring row A now clashes with the live row -> blocked', $q$UPDATE jobhistory SET is_deleted = FALSE WHERE empno='ZZ001' AND jobcode='PR1' AND effdate='2026-01-01'$q$, '23505'),
            (9,  'create employee ZZ002', $q$INSERT INTO employee (empno,lastname,firstname,gender,birthdate,hiredate) VALUES ('ZZ002','TEST','Two','F','1991-01-01','2020-01-01')$q$, 'OK'),
            (10, 'a DIFFERENT employee may use the same date', $q$INSERT INTO jobhistory (empno,jobcode,effdate,salary,deptcode) VALUES ('ZZ002','PR1','2026-01-01',1000,'IT')$q$, 'OK'),
            (11, 'separation date BEFORE hire date -> blocked', $q$UPDATE employee SET sepdate = DATE '2019-12-31' WHERE empno='ZZ001'$q$, '23514'),
            (12, 'separation date AFTER hire date -> allowed', $q$UPDATE employee SET sepdate = DATE '2026-12-31' WHERE empno='ZZ001'$q$, 'OK'),
            (13, 'existing data still valid (no live duplicates)', $q$SELECT 1/count(*) FROM (SELECT 1) x WHERE NOT EXISTS (SELECT empno, effdate FROM jobhistory WHERE NOT is_deleted GROUP BY empno, effdate HAVING count(*) > 1)$q$, 'OK')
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
