-- =====================================================================
-- S3-DBA-01: Employee Current Job and Department Test
-- Run AFTER migration 0010.
-- Read-only tests: no database records are changed.
-- =====================================================================

SELECT
    'View exists' AS test_name,
    CASE
        WHEN EXISTS (
            SELECT 1
            FROM information_schema.views
            WHERE table_schema = 'public'
              AND table_name = 'v_employee_current_job'
        )
        THEN 'PASS'
        ELSE 'FAIL'
    END AS result;

SELECT
    'Employee 00001 current assignment' AS test_name,
    CASE
        WHEN EXISTS (
            SELECT 1
            FROM public.v_employee_current_job
            WHERE empno = '00001'
              AND jobcode = 'PR2'
              AND jobdesc = 'Programmer 2'
              AND deptcode = 'IT'
              AND deptname = 'Information Tech'
        )
        THEN 'PASS'
        ELSE 'FAIL'
    END AS result;

SELECT
    'No duplicate employee rows' AS test_name,
    CASE
        WHEN NOT EXISTS (
            SELECT empno
            FROM public.v_employee_current_job
            GROUP BY empno
            HAVING COUNT(*) > 1
        )
        THEN 'PASS'
        ELSE 'FAIL'
    END AS result;

SELECT
    'All active employees included' AS test_name,
    CASE
        WHEN (
            SELECT COUNT(*)
            FROM public.v_employee_current_job
        ) = (
            SELECT COUNT(*)
            FROM public.employee_active
        )
        THEN 'PASS'
        ELSE 'FAIL'
    END AS result;


-- Display the completed view.
SELECT *
FROM public.v_employee_current_job
ORDER BY empno;
