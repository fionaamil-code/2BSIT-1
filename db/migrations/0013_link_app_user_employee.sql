-- =====================================================================
-- 0013_link_app_user_employee.sql      Task: S3-DBA-03
-- Links a login account (app_user) to the employee it belongs to.
--   * app_user.empno  -> employee.empno   (optional: superadmins may have none)
--   * one live account per employee (partial unique index)
--   * an employee cannot be soft-deleted while a live account is linked to it
--     (trg_check_children is replaced: identical to 0001 + one extra line)
--   * v_user_employee: account + employee name + current job in one view
-- Run AFTER 0012.
-- =====================================================================

ALTER TABLE app_user
    ADD COLUMN empno VARCHAR(5) REFERENCES employee (empno);

-- One live account per employee.  (Also serves as the index on the FK.)
CREATE UNIQUE INDEX app_user_empno_uq
    ON app_user (empno)
 WHERE empno IS NOT NULL AND NOT is_deleted;

-- Replaces trg_check_children() from 0001.  ONLY CHANGE: the 'employee' branch
-- also counts live app_user rows linked to that employee.
CREATE OR REPLACE FUNCTION trg_check_children() RETURNS TRIGGER
LANGUAGE plpgsql AS $$
DECLARE
    v_n INT := 0;
BEGIN
    IF NOT (NEW.is_deleted AND NOT OLD.is_deleted) THEN
        RETURN NEW;                                  -- not a soft delete
    END IF;

    CASE TG_TABLE_NAME
        WHEN 'employee' THEN
            SELECT count(*) INTO v_n FROM (
                SELECT 1 FROM jobhistory WHERE empno = OLD.empno AND NOT is_deleted
                UNION ALL
                SELECT 1 FROM sales      WHERE empno = OLD.empno AND NOT is_deleted
                UNION ALL
                SELECT 1 FROM app_user   WHERE empno = OLD.empno AND NOT is_deleted) c;
        WHEN 'department' THEN
            SELECT count(*) INTO v_n FROM jobhistory
             WHERE deptcode = OLD.deptcode AND NOT is_deleted;
        WHEN 'job' THEN
            SELECT count(*) INTO v_n FROM jobhistory
             WHERE jobcode = OLD.jobcode AND NOT is_deleted;
        WHEN 'customer' THEN
            SELECT count(*) INTO v_n FROM sales
             WHERE custno = OLD.custno AND NOT is_deleted;
        WHEN 'sales' THEN
            SELECT count(*) INTO v_n FROM (
                SELECT 1 FROM salesdetail WHERE transno = OLD.transno AND NOT is_deleted
                UNION ALL
                SELECT 1 FROM payment     WHERE transno = OLD.transno AND NOT is_deleted) c;
        WHEN 'product' THEN
            SELECT count(*) INTO v_n FROM (
                SELECT 1 FROM salesdetail WHERE prodcode = OLD.prodcode AND NOT is_deleted
                UNION ALL
                SELECT 1 FROM pricehist   WHERE prodcode = OLD.prodcode AND NOT is_deleted) c;
        ELSE
            NULL;                                    -- child tables: nothing to check
    END CASE;

    IF v_n > 0 THEN
        RAISE EXCEPTION 'Cannot delete % row: % active related record(s) still exist.', TG_TABLE_NAME, v_n;
    END IF;
    RETURN NEW;
END;
$$;

-- Account + employee + current job (for "who is logged in" and the profile page).
CREATE OR REPLACE VIEW v_user_employee AS
SELECT u.user_id,
       u.email,
       u.first_name,
       u.last_name,
       u.role_id,
       u.empno,
       cj.lastname  AS emp_lastname,
       cj.firstname AS emp_firstname,
       cj.jobdesc,
       cj.deptname
  FROM app_user u
  LEFT JOIN v_employee_current_job cj ON cj.empno = u.empno
 WHERE NOT u.is_deleted;

ALTER VIEW v_user_employee SET (security_invoker = true);


-- =====================================================================
-- Usage note for the developer:
--   link   : UPDATE app_user SET empno = '00005' WHERE user_id = :uid;
--   unlink : UPDATE app_user SET empno = NULL    WHERE user_id = :uid;
--   errors : 23505 = that employee already has a live account
--            23503 = that employee number does not exist
-- Verify (run each SELECT separately):
--   SELECT column_name FROM information_schema.columns
--    WHERE table_name = 'app_user' AND column_name = 'empno';          -- 1 row
--   SELECT * FROM v_user_employee;                                      -- empno NULL for now
-- Test: tests/S3-DBA-04_delete_checks_test.sql (includes the account link checks)
-- =====================================================================
