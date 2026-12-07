-- =====================================================================
-- 0014_hr_demo_data.sql                Task: S3-DBA-05
-- Small HR demo set (names start with "DEMO") covering the cases the screens must show:
--   D0001  3 job-history rows (two raises + a promotion)  -> timeline, current job
--   D0002  1 live row + 1 soft-deleted (mistake) row      -> Inactive history row
--   D0003  NO job history                                  -> current job shows "-"
--   D0004  separated (sepdate) but NOT deleted             -> sepdate vs status
--   D0005  soft-deleted employee                           -> Inactive row + Restore
--   DM3    soft-deleted department,  DMJ4 soft-deleted job
-- Run AFTER 0013.  Skips itself if already loaded.
-- =====================================================================

DO $demo$
BEGIN
    IF EXISTS (SELECT 1 FROM employee WHERE empno = 'D0001') THEN
        RAISE NOTICE 'HR demo data already loaded - skipped.';
        RETURN;
    END IF;

    PERFORM set_app_user('demo-seed');

    INSERT INTO department (deptcode, deptname) VALUES
        ('DM1', 'DEMO Engineering'),
        ('DM2', 'DEMO Sales'),
        ('DM3', 'DEMO Finance');

    INSERT INTO job (jobcode, jobdesc) VALUES
        ('DMJ1', 'DEMO Engineer'),
        ('DMJ2', 'DEMO Sr Engineer'),
        ('DMJ3', 'DEMO Sales Rep'),
        ('DMJ4', 'DEMO Accountant');

    INSERT INTO employee (empno, lastname, firstname, gender, birthdate, hiredate, sepdate) VALUES
        ('D0001', 'DEMO Santos', 'Maria', 'F', '1990-05-12', '2020-03-01', NULL),
        ('D0002', 'DEMO Reyes',  'Juan',  'M', '1988-11-03', '2019-07-15', NULL),
        ('D0003', 'DEMO Cruz',   'Ana',   'F', '1995-02-20', '2021-01-10', NULL),
        ('D0004', 'DEMO Garcia', 'Pedro', 'M', '1985-08-30', '2018-05-01', '2025-12-31'),
        ('D0005', 'DEMO Lopez',  'Rita',  'F', '1992-09-09', '2022-02-02', NULL);

    INSERT INTO jobhistory (empno, jobcode, effdate, salary, deptcode) VALUES
        ('D0001', 'DMJ1', '2020-03-01', 45000, 'DM1'),
        ('D0001', 'DMJ1', '2022-01-01', 52000, 'DM1'),
        ('D0001', 'DMJ2', '2024-01-01', 65000, 'DM1'),
        ('D0002', 'DMJ3', '2019-07-15', 38000, 'DM2'),
        ('D0002', 'DMJ3', '2020-01-01', 39000, 'DM2'),   -- entered by mistake, deleted below
        ('D0004', 'DMJ3', '2018-05-01', 36000, 'DM2'),
        ('D0004', 'DMJ3', '2021-06-01', 40000, 'DM2');

    -- soft-delete: children first, then the parent
    UPDATE jobhistory SET is_deleted = TRUE WHERE empno = 'D0002' AND effdate = '2020-01-01';
    UPDATE department SET is_deleted = TRUE WHERE deptcode = 'DM3';
    UPDATE job        SET is_deleted = TRUE WHERE jobcode  = 'DMJ4';
    UPDATE employee   SET is_deleted = TRUE WHERE empno    = 'D0005';
END
$demo$;


-- Verify (run each SELECT separately):
--   -- 4 live demo employees + 1 deleted:
--   SELECT empno, lastname, is_deleted, sepdate, stamp FROM employee WHERE empno LIKE 'D0%' ORDER BY empno;
--   -- current jobs: D0001 DMJ2 65000 | D0002 DMJ3 38000 | D0003 NULL | D0004 DMJ3 40000 (D0005 hidden):
--   SELECT empno, jobcode, salary FROM v_employee_current_job WHERE empno LIKE 'D0%' ORDER BY empno;
--   -- D0001 timeline: 3 rows, only the 2024 row is_current:
--   SELECT * FROM v_employee_job_timeline WHERE empno = 'D0001' ORDER BY effdate DESC;
