-- S3-DBA-04: child-record delete checks for employee, department and job
-- (+ the app_user link from 0013). Run AFTER 0013.
-- HOW TO RUN: paste the WHOLE file in Supabase > SQL Editor > Run.
-- HOW TO READ THE RESULT: the editor ends with a red message that starts with
-- "TEST REPORT". That is NORMAL - it is how this test reports AND how it
-- undoes everything it did, so nothing is left in your database.
--   PASS = good.   FAIL = problem.   P0001 = "blocked by a rule" (what we want).
DO $test$
DECLARE
    t     RECORD;
    got   TEXT;
    rpt   TEXT := '';
    fails INT  := 0;
BEGIN
    FOR t IN
        SELECT * FROM (VALUES
            (1,  'employee 00001 has active job history -> soft delete blocked', $q$UPDATE employee SET is_deleted = TRUE WHERE empno = '00001'$q$, 'P0001'),
            (2,  'department IT has active job history -> blocked', $q$UPDATE department SET is_deleted = TRUE WHERE deptcode = 'IT'$q$, 'P0001'),
            (3,  'job PR1 has active job history -> blocked', $q$UPDATE job SET is_deleted = TRUE WHERE jobcode = 'PR1'$q$, 'P0001'),
            (4,  'hard DELETE of an employee is blocked', $q$DELETE FROM employee WHERE empno = '00001'$q$, 'P0001'),
            (5,  'hard DELETE of a department is blocked', $q$DELETE FROM department WHERE deptcode = 'IT'$q$, 'P0001'),
            (6,  'hard DELETE of a job is blocked', $q$DELETE FROM job WHERE jobcode = 'PR1'$q$, 'P0001'),
            (7,  'create department ZZZ', $q$INSERT INTO department (deptcode,deptname) VALUES ('ZZZ','TEST dept')$q$, 'OK'),
            (8,  'create job ZZZZ', $q$INSERT INTO job (jobcode,jobdesc) VALUES ('ZZZZ','TEST job')$q$, 'OK'),
            (9,  'create employee ZZ001', $q$INSERT INTO employee (empno,lastname,firstname,gender,birthdate,hiredate) VALUES ('ZZ001','TEST','Employee','M','1990-01-01','2020-01-01')$q$, 'OK'),
            (10, 'give ZZ001 one job-history row (job ZZZZ, dept ZZZ)', $q$INSERT INTO jobhistory (empno,jobcode,effdate,salary,deptcode) VALUES ('ZZ001','ZZZZ','2026-01-01',1000,'ZZZ')$q$, 'OK'),
            (11, 'job ZZZZ is used by an active history row -> blocked', $q$UPDATE job SET is_deleted = TRUE WHERE jobcode = 'ZZZZ'$q$, 'P0001'),
            (12, 'department ZZZ is used by an active history row -> blocked', $q$UPDATE department SET is_deleted = TRUE WHERE deptcode = 'ZZZ'$q$, 'P0001'),
            (13, 'employee ZZ001 has an active history row -> blocked', $q$UPDATE employee SET is_deleted = TRUE WHERE empno = 'ZZ001'$q$, 'P0001'),
            (14, 'soft-delete the history row', $q$UPDATE jobhistory SET is_deleted = TRUE WHERE empno = 'ZZ001'$q$, 'OK'),
            (15, 'job ZZZZ now deletable (only DELETED children left)', $q$UPDATE job SET is_deleted = TRUE WHERE jobcode = 'ZZZZ'$q$, 'OK'),
            (16, 'check: job stamp starts with DELETE', $q$SELECT 1/count(*) FROM (SELECT 1) x WHERE EXISTS (SELECT 1 FROM job WHERE jobcode='ZZZZ' AND is_deleted AND stamp LIKE 'DELETE %')$q$, 'OK'),
            (17, 'department ZZZ now deletable', $q$UPDATE department SET is_deleted = TRUE WHERE deptcode = 'ZZZ'$q$, 'OK'),
            (18, 'check: department_active hides ZZZ', $q$SELECT 1/count(*) FROM (SELECT 1) x WHERE NOT EXISTS (SELECT 1 FROM department_active WHERE deptcode='ZZZ')$q$, 'OK'),
            (19, 'restore job ZZZZ', $q$UPDATE job SET is_deleted = FALSE WHERE jobcode = 'ZZZZ'$q$, 'OK'),
            (20, 'check: job stamp starts with RESTORE', $q$SELECT 1/count(*) FROM (SELECT 1) x WHERE EXISTS (SELECT 1 FROM job WHERE jobcode='ZZZZ' AND NOT is_deleted AND stamp LIKE 'RESTORE %')$q$, 'OK'),
            (21, 'give ZZ001 one sale', $q$INSERT INTO sales (transno,salesdate,custno,empno) VALUES ('TRZ00003', CURRENT_DATE, 'C0001', 'ZZ001')$q$, 'OK'),
            (22, 'employee ZZ001 has an active sale -> blocked', $q$UPDATE employee SET is_deleted = TRUE WHERE empno = 'ZZ001'$q$, 'P0001'),
            (23, 'soft-delete that sale', $q$UPDATE sales SET is_deleted = TRUE WHERE transno = 'TRZ00003'$q$, 'OK'),
            (24, 'create a login account', $q$INSERT INTO app_user (email,first_name,last_name) VALUES ('zz.test1@example.test','Test','Link')$q$, 'OK'),
            (25, 'link the account to employee ZZ001', $q$UPDATE app_user SET empno = 'ZZ001' WHERE email = 'zz.test1@example.test'$q$, 'OK'),
            (26, 'employee ZZ001 has a live account -> blocked', $q$UPDATE employee SET is_deleted = TRUE WHERE empno = 'ZZ001'$q$, 'P0001'),
            (27, 'a SECOND live account for the same employee -> blocked', $q$INSERT INTO app_user (email,first_name,last_name,empno) VALUES ('zz.test2@example.test','Test','Two','ZZ001')$q$, '23505'),
            (28, 'link to an employee that does not exist -> blocked', $q$UPDATE app_user SET empno = 'NOPE9' WHERE email = 'zz.test1@example.test'$q$, '23503'),
            (29, 'soft-delete the account', $q$UPDATE app_user SET is_deleted = TRUE WHERE email = 'zz.test1@example.test'$q$, 'OK'),
            (30, 'employee ZZ001 now deletable', $q$UPDATE employee SET is_deleted = TRUE WHERE empno = 'ZZ001'$q$, 'OK'),
            (31, 'check: audit_log recorded the DELETE of ZZ001', $q$SELECT 1/count(*) FROM (SELECT 1) x WHERE EXISTS (SELECT 1 FROM audit_log WHERE table_name='employee' AND record_key='ZZ001' AND action='DELETE')$q$, 'OK')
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
