-- S4-DBA-02: payment balance. Run AFTER 0017. Read-only.
-- Run as ONE statement. Every row of the result must say PASS.
SELECT 'TR000001: total 3284.70, paid 3284.70, balance 0, Paid' AS check_name,
       CASE WHEN EXISTS (SELECT 1 FROM v_sales_balance
                          WHERE transno = 'TR000001' AND total = 3284.70 AND paid = 3284.70
                            AND balance = 0 AND pay_status = 'Paid') THEN 'PASS' ELSE 'FAIL' END AS result
UNION ALL
SELECT 'TR000003: total 7.50, paid 7.50, Paid',
       CASE WHEN EXISTS (SELECT 1 FROM v_sales_balance
                          WHERE transno = 'TR000003' AND total = 7.50 AND paid = 7.50
                            AND pay_status = 'Paid') THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'TR000093 is Overpaid (paid 6953.08 of 5953.08, balance -1000.00)',
       CASE WHEN EXISTS (SELECT 1 FROM v_sales_balance
                          WHERE transno = 'TR000093' AND paid = 6953.08 AND total = 5953.08
                            AND balance = -1000.00 AND pay_status = 'Overpaid') THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'every Unpaid sale has balance = total',
       CASE WHEN (SELECT count(*) FROM v_sales_balance WHERE pay_status = 'Unpaid' AND balance <> total) = 0 THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'balance = total - paid for every sale (sum check)',
       CASE WHEN (SELECT sum(total) - sum(paid) FROM v_sales_balance) = (SELECT sum(balance) FROM v_sales_balance) THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'customer balances add up to sale balances',
       CASE WHEN (SELECT sum(balance) FROM v_customer_balance) = (SELECT sum(balance) FROM v_sales_balance) THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'every live customer appears in v_customer_balance (even with no sales)',
       CASE WHEN (SELECT count(*) FROM v_customer_balance) = (SELECT count(*) FROM customer_active) THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'payment amount must be > 0 (constraint exists)',
       CASE WHEN EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'payment_amount_ck') THEN 'PASS' ELSE 'FAIL' END;
