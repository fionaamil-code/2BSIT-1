-- =====================================================================
-- 0011_employee_job_timeline_view.sql  Task: S3-DBA-01 (follow-up, small)
-- Your merged 0010 gives each employee's CURRENT job (v_employee_current_job).
-- This adds the other half the HR screens and reports need: the whole history.
--   v_employee_job_timeline  every live job-history row of every live employee,
--                            with job/department names and is_current = TRUE on the
--                            row that v_employee_current_job would show
--                            (latest effdate that is not in the future).
-- Used by: report_employee_job_history() (0018) and the Employee profile timeline.
-- Run AFTER 0010.
-- =====================================================================

CREATE OR REPLACE VIEW public.v_employee_job_timeline AS
SELECT jh.empno,
       jh.effdate,
       jh.jobcode,
       j.jobdesc,
       jh.deptcode,
       d.deptname,
       jh.salary,
       (jh.effdate = max(jh.effdate) FILTER (WHERE jh.effdate <= CURRENT_DATE)
                         OVER (PARTITION BY jh.empno)) AS is_current
  FROM public.jobhistory_active jh
  JOIN public.employee_active e        ON e.empno = jh.empno
  LEFT JOIN public.job j               ON j.jobcode = jh.jobcode
  LEFT JOIN public.department d        ON d.deptcode = jh.deptcode;

-- Respect Row Level Security of the underlying tables.
ALTER VIEW public.v_employee_job_timeline SET (security_invoker = true);


-- Verify (run each SELECT separately):
--   -- employee 00007 went ANYS -> MGR -> VP; only the VP row is current:
--   SELECT * FROM public.v_employee_job_timeline WHERE empno = '00007' ORDER BY effdate DESC;
--   -- every employee that has history has exactly ONE current row (expected: 0 rows):
--   SELECT empno FROM public.v_employee_job_timeline
--    GROUP BY empno HAVING count(*) FILTER (WHERE is_current) <> 1;
