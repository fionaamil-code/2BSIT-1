-- =====================================================================
-- 0015_hr_indexes.sql                  Task: S3-DBA-06 (part 1: indexes)
-- Indexes the HR screens need:
--   * employee search box (name ILIKE '%text%')  -> trigram indexes (pg_trgm from 0006)
--   * foreign keys (Postgres does NOT index these automatically)
--   * "current job" lookup is already served by jobhistory_emp_effdate_uq (0012)
-- Run AFTER 0014.   Part 2 (backup / restore) is db/backup.ps1 and db/restore.ps1.
-- =====================================================================

CREATE INDEX IF NOT EXISTS employee_lastname_trgm_idx ON employee
    USING gin (lastname extensions.gin_trgm_ops) WHERE NOT is_deleted;
CREATE INDEX IF NOT EXISTS employee_firstname_trgm_idx ON employee
    USING gin (firstname extensions.gin_trgm_ops) WHERE NOT is_deleted;

CREATE INDEX IF NOT EXISTS jobhistory_jobcode_idx  ON jobhistory (jobcode);
CREATE INDEX IF NOT EXISTS jobhistory_deptcode_idx ON jobhistory (deptcode);
CREATE INDEX IF NOT EXISTS sales_empno_idx         ON sales (empno);


-- Verify (expected: 5 rows):
--   SELECT indexname FROM pg_indexes WHERE schemaname = 'public' AND indexname IN
--     ('employee_lastname_trgm_idx','employee_firstname_trgm_idx',
--      'jobhistory_jobcode_idx','jobhistory_deptcode_idx','sales_empno_idx');
-- Tiny tables (~30 employees): Postgres will still choose a Seq Scan, which is CORRECT.
-- The indexes matter when the data grows (see tests/S2-DBA-06_search_perf_check.sql for the
-- same experiment with 200,000 fake rows).
