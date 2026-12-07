-- =====================================================================
-- 0016_sales_totals.sql                Task: S4-DBA-01
-- Sales totals and line amounts (derived data - never stored, see Student Guide 2.2):
--   v_saleline     one row per LIVE sale line: unit price AS OF THE SALE DATE and
--                  lineTotal = quantity x unitPrice (rounded to 2 decimals)
--   v_sales_total  one row per sale (also deleted ones, for the Admin view) with
--                  line_count and total.  A deleted sale shows total 0.
--   sale_total()   total of one sale
-- Uses price_as_of() from 0007.  "Live" = the sale AND the line are not soft-deleted.
-- Run AFTER 0015.
-- =====================================================================

CREATE OR REPLACE VIEW v_saleline AS
SELECT s.transno,
       s.salesdate,
       s.custno,
       s.empno,
       d.prodcode,
       p.description,
       p.unit,
       d.quantity,
       pr.unitprice,
       round(d.quantity * pr.unitprice, 2) AS linetotal
  FROM sales s
  JOIN salesdetail d ON d.transno = s.transno AND NOT d.is_deleted
  JOIN product     p ON p.prodcode = d.prodcode
  LEFT JOIN LATERAL (SELECT price_as_of(d.prodcode, s.salesdate) AS unitprice) pr ON TRUE
 WHERE NOT s.is_deleted;

CREATE OR REPLACE VIEW v_sales_total AS
SELECT s.transno,
       s.salesdate,
       s.custno,
       c.custname,
       s.empno,
       (e.firstname || ' ' || e.lastname) AS salesperson,
       s.is_deleted,
       s.stamp,
       COALESCE(t.line_count, 0) AS line_count,
       COALESCE(t.total, 0)      AS total
  FROM sales s
  LEFT JOIN customer c ON c.custno = s.custno
  LEFT JOIN employee e ON e.empno  = s.empno
  LEFT JOIN (SELECT l.transno, count(*) AS line_count, sum(l.linetotal) AS total
               FROM v_saleline l
              GROUP BY l.transno) t ON t.transno = s.transno;

CREATE OR REPLACE FUNCTION sale_total(p_transno VARCHAR) RETURNS NUMERIC
LANGUAGE sql STABLE AS $$
    SELECT COALESCE(sum(l.linetotal), 0)
      FROM v_saleline l
     WHERE l.transno = p_transno;
$$;

ALTER VIEW v_saleline    SET (security_invoker = true);
ALTER VIEW v_sales_total SET (security_invoker = true);


-- Try it (one statement at a time):
--   SELECT * FROM v_saleline WHERE transno = 'TR000001' ORDER BY prodcode;   -- 4 lines
--   SELECT * FROM v_sales_total WHERE transno IN ('TR000001','TR000003');    -- 3284.70 and 7.50
--   SELECT sale_total('TR000001');                                            -- 3284.70
-- Note: PC0002 on TR000001 costs 179.99 (the price on 2010-06-27), NOT the later 197.99.
-- Test: tests/S4-DBA-01_sales_totals_test.sql
