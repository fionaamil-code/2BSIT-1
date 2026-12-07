-- =====================================================================
-- 0012_jobhistory_validation.sql       Task: S3-DBA-02
-- Job history validation:
--   * an employee cannot have TWO live job-history rows with the same effective
--     date (even if the job code is different).
--   * (bonus, from the Student Guide 4.2) separation date can never be before
--     the hire date.
-- Soft-deleted rows do not count, so a mistaken row can be deleted and re-entered.
-- Run AFTER 0011.
-- =====================================================================

-- Partial unique index: only LIVE rows compete for a date.
CREATE UNIQUE INDEX IF NOT EXISTS jobhistory_emp_effdate_uq
    ON jobhistory (empno, effdate)
 WHERE NOT is_deleted;

-- Separation date must not be before the hire date (NULL = still employed).
ALTER TABLE employee
    ADD CONSTRAINT employee_sepdate_ck
    CHECK (sepdate IS NULL OR sepdate >= hiredate);


-- Error codes the app can translate into friendly messages:
--   23505 unique_violation   "This employee already has a job-history entry on that date"
--   23514 check_violation    "Separation date cannot be before the hire date"
-- Note: RESTORING a deleted history row fails with 23505 if a live row now uses
-- the same date - the screen should show the same friendly message.
-- Test: tests/S3-DBA-02_jobhistory_validation_test.sql
