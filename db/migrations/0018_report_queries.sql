-- =====================================================================
-- 0018_report_queries.sql              Task: S4-DBA-03
-- One database object per report (the developer just calls it):
--   no inputs  -> VIEW      v_report_product_master, v_report_active_employees,
--                           v_report_all_employees
--   with input -> FUNCTION  report_employee_job_history(empno)
--                           report_top_customers(from, to, top_n)
--                           report_top_products (from, to, top_n)
--                           report_top_sales    (from, to, top_n)
-- Date range: NULL means "no limit" on that side.  Top N: 10 by default.
-- Only LIVE sales/lines/customers/products count.  Ties are broken by code so the
-- ranking is always the same.  Run AFTER 0017.
-- =====================================================================

-- Helps the date-range reports.
CREATE INDEX IF NOT EXISTS sales_salesdate_idx ON sales (salesdate) WHERE NOT is_deleted;

-- 1. Product Master List (current price) -----------------------------------------
CREATE OR REPLACE VIEW v_report_product_master AS
SELECT p.prodcode, p.description, p.unit, p.unitprice
  FROM product_prices_as_of() p;

-- 2. Active Employees (not separated) --------------------------------------------
CREATE OR REPLACE VIEW v_report_active_employees AS
SELECT e.empno, e.lastname, e.firstname, e.gender, e.birthdate, e.hiredate
  FROM employee e
 WHERE NOT e.is_deleted
   AND e.sepdate IS NULL;

-- 3. All Employees (including separated) -----------------------------------------
CREATE OR REPLACE VIEW v_report_all_employees AS
SELECT e.empno, e.lastname, e.firstname, e.gender, e.birthdate, e.hiredate, e.sepdate,
       CASE WHEN e.sepdate IS NULL THEN 'Active' ELSE 'Separated' END AS employment_status
  FROM employee e
 WHERE NOT e.is_deleted;

-- 4. Employee Job History (one employee, newest first) ---------------------------
CREATE OR REPLACE FUNCTION report_employee_job_history(p_empno VARCHAR)
RETURNS TABLE (effdate DATE, jobcode TEXT, jobdesc TEXT, deptcode TEXT, deptname TEXT,
               salary NUMERIC, is_current BOOLEAN)
LANGUAGE sql STABLE AS $$
    SELECT t.effdate, t.jobcode::text, t.jobdesc::text, t.deptcode::text, t.deptname::text,
           t.salary, t.is_current
      FROM v_employee_job_timeline t
     WHERE t.empno = p_empno
     ORDER BY t.effdate DESC;
$$;

-- 5. Top Customers by sales ---------------------------------------------------------
CREATE OR REPLACE FUNCTION report_top_customers(
    p_from DATE DEFAULT NULL, p_to DATE DEFAULT NULL, p_topn INT DEFAULT 10)
RETURNS TABLE (rank_no BIGINT, custno TEXT, custname TEXT, total_sales NUMERIC)
LANGUAGE sql STABLE AS $$
    SELECT row_number() OVER (ORDER BY x.total_sales DESC, x.custno),
           x.custno, x.custname, x.total_sales
      FROM (SELECT c.custno::text AS custno, c.custname::text AS custname,
                   sum(l.linetotal) AS total_sales
              FROM v_saleline l
              JOIN customer c ON c.custno = l.custno AND NOT c.is_deleted
             WHERE (p_from IS NULL OR l.salesdate >= p_from)
               AND (p_to   IS NULL OR l.salesdate <= p_to)
             GROUP BY c.custno, c.custname) x
     ORDER BY x.total_sales DESC, x.custno
     LIMIT p_topn;
$$;

-- 6. Top Products by sales amount ------------------------------------------------------
CREATE OR REPLACE FUNCTION report_top_products(
    p_from DATE DEFAULT NULL, p_to DATE DEFAULT NULL, p_topn INT DEFAULT 10)
RETURNS TABLE (rank_no BIGINT, prodcode TEXT, description TEXT, qty_sold NUMERIC, sales_amount NUMERIC)
LANGUAGE sql STABLE AS $$
    SELECT row_number() OVER (ORDER BY x.sales_amount DESC, x.prodcode),
           x.prodcode, x.description, x.qty_sold, x.sales_amount
      FROM (SELECT l.prodcode::text AS prodcode, l.description::text AS description,
                   sum(l.quantity) AS qty_sold, sum(l.linetotal) AS sales_amount
              FROM v_saleline l
             WHERE (p_from IS NULL OR l.salesdate >= p_from)
               AND (p_to   IS NULL OR l.salesdate <= p_to)
             GROUP BY l.prodcode, l.description) x
     ORDER BY x.sales_amount DESC, x.prodcode
     LIMIT p_topn;
$$;

-- 7. Top Sales (the biggest individual sales) --------------------------------------------
CREATE OR REPLACE FUNCTION report_top_sales(
    p_from DATE DEFAULT NULL, p_to DATE DEFAULT NULL, p_topn INT DEFAULT 10)
RETURNS TABLE (rank_no BIGINT, transno TEXT, salesdate DATE, custname TEXT, salesperson TEXT, total NUMERIC)
LANGUAGE sql STABLE AS $$
    SELECT row_number() OVER (ORDER BY st.total DESC, st.transno),
           st.transno::text, st.salesdate, st.custname::text, st.salesperson::text, st.total
      FROM v_sales_total st
     WHERE NOT st.is_deleted
       AND st.line_count > 0
       AND (p_from IS NULL OR st.salesdate >= p_from)
       AND (p_to   IS NULL OR st.salesdate <= p_to)
     ORDER BY st.total DESC, st.transno
     LIMIT p_topn;
$$;

ALTER VIEW v_report_product_master    SET (security_invoker = true);
ALTER VIEW v_report_active_employees  SET (security_invoker = true);
ALTER VIEW v_report_all_employees     SET (security_invoker = true);


-- Try it (one statement at a time):
--   SELECT * FROM v_report_product_master ORDER BY prodcode;
--   SELECT * FROM v_report_active_employees ORDER BY empno;
--   SELECT * FROM v_report_all_employees ORDER BY empno;
--   SELECT * FROM report_employee_job_history('00007');                      -- VP row first
--   SELECT * FROM report_top_customers('2010-07-01', '2010-12-31', 5);
--   SELECT * FROM report_top_products(NULL, NULL, 5);
--   SELECT * FROM report_top_sales('2011-01-01', NULL, 3);
-- Cross-check (Student Guide "Try it"): the three Top-N reports must give the SAME grand total
-- when Top N is large enough to include everything (see tests/S4-DBA-03_reports_test.sql).
-- Rights: the database does not decide who may run a report; the server must check
-- reports.* rights first. Salaries and birth dates are personal data.
