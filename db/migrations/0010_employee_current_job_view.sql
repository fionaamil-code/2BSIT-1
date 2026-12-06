-- =====================================================================
-- 0010_employee_current_job_view.sql
-- Task: S3-DBA-01
-- Purpose: Show each employee's latest job and department assignment.
-- Run AFTER 0009.
-- =====================================================================

CREATE OR REPLACE VIEW public.v_employee_current_job AS
SELECT
    e.empno,
    e.firstname,
    e.lastname,
    e.hiredate,
    e.sepdate,
    h.jobcode,
    j.jobdesc,
    h.deptcode,
    d.deptname,
    h.effdate,
    h.salary

FROM public.employee_active e

LEFT JOIN LATERAL (
    SELECT
        jh.empno,
        jh.jobcode,
        jh.deptcode,
        jh.effdate,
        jh.salary
    FROM public.jobhistory_active jh
    WHERE jh.empno = e.empno
      AND jh.effdate <= CURRENT_DATE
    ORDER BY jh.effdate DESC
    LIMIT 1
) h ON TRUE

LEFT JOIN public.job_active j
    ON j.jobcode = h.jobcode

LEFT JOIN public.department_active d
    ON d.deptcode = h.deptcode;

-- Respect Row Level Security of the underlying tables.
ALTER VIEW public.v_employee_current_job
SET (security_invoker = true);


-- =====================================================================
-- VERIFY:
-- SELECT * FROM public.v_employee_current_job
-- ORDER BY empno;
--
-- Example:
-- SELECT * FROM public.v_employee_current_job
-- WHERE empno = '00001';
-- Expected:
-- Job: PR2
-- Description: Programmer 2
-- Department: IT
-- Department Name: Information Tech
-- =====================================================================
