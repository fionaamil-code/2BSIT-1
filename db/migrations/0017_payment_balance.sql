-- =====================================================================
-- 0017_payment_balance.sql             Task: S4-DBA-02
-- Payment balance per sale and per customer:   balance = total - payments
--   v_sales_balance     one row per LIVE sale: total, paid, balance, pay_status
--   v_customer_balance  one row per LIVE customer: sales_count, total, paid, balance
-- pay_status: Unpaid (nothing paid) / Partial / Paid / Overpaid (paid more than total)
-- Soft-deleted payments are ignored.  Also adds:
--   * CHECK amount > 0 on payment (all existing rows are already positive)
--   * index on payment(transno) for the FK
-- Run AFTER 0016.
-- =====================================================================

ALTER TABLE payment
    ADD CONSTRAINT payment_amount_ck CHECK (amount > 0);

CREATE INDEX IF NOT EXISTS payment_transno_idx ON payment (transno) WHERE NOT is_deleted;

CREATE OR REPLACE VIEW v_sales_balance AS
SELECT st.transno,
       st.salesdate,
       st.custno,
       st.custname,
       st.empno,
       st.salesperson,
       st.total,
       COALESCE(p.paid, 0)              AS paid,
       st.total - COALESCE(p.paid, 0)   AS balance,
       CASE
           WHEN COALESCE(p.paid, 0) = 0        THEN 'Unpaid'
           WHEN COALESCE(p.paid, 0) < st.total THEN 'Partial'
           WHEN COALESCE(p.paid, 0) = st.total THEN 'Paid'
           ELSE 'Overpaid'
       END AS pay_status
  FROM v_sales_total st
  LEFT JOIN (SELECT py.transno, sum(py.amount) AS paid
               FROM payment py
              WHERE NOT py.is_deleted
              GROUP BY py.transno) p ON p.transno = st.transno
 WHERE NOT st.is_deleted;

CREATE OR REPLACE VIEW v_customer_balance AS
SELECT c.custno,
       c.custname,
       c.payterm,
       COUNT(b.transno)               AS sales_count,
       COALESCE(SUM(b.total), 0)      AS total,
       COALESCE(SUM(b.paid), 0)       AS paid,
       COALESCE(SUM(b.balance), 0)    AS balance
  FROM customer c
  LEFT JOIN v_sales_balance b ON b.custno = c.custno
 WHERE NOT c.is_deleted
 GROUP BY c.custno, c.custname, c.payterm;

ALTER VIEW v_sales_balance    SET (security_invoker = true);
ALTER VIEW v_customer_balance SET (security_invoker = true);


-- Try it (one statement at a time):
--   SELECT * FROM v_sales_balance WHERE transno IN ('TR000001','TR000003');  -- Paid, balance 0
--   SELECT * FROM v_sales_balance WHERE pay_status = 'Overpaid';              -- TR000093 (6953.08 paid of 5953.08)
--   SELECT * FROM v_customer_balance ORDER BY balance DESC LIMIT 10;
--   -- the books must agree (balance = total - paid):
--   SELECT sum(total) - sum(paid) AS expected, sum(balance) AS actual FROM v_sales_balance;
-- Test: tests/S4-DBA-02_payment_balance_test.sql
