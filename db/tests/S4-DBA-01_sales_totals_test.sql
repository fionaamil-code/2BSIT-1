-- S4-DBA-01: sales totals and line amounts. Run AFTER 0016. Read-only.
-- Run as ONE statement. Every row of the result must say PASS.
SELECT 'TR000001 total = 3284.70' AS check_name,
       CASE WHEN (SELECT total FROM v_sales_total WHERE transno = 'TR000001') = 3284.70 THEN 'PASS' ELSE 'FAIL' END AS result
UNION ALL
SELECT 'TR000003 total = 7.50',
       CASE WHEN (SELECT total FROM v_sales_total WHERE transno = 'TR000003') = 7.50 THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'TR000001 has 4 lines',
       CASE WHEN (SELECT line_count FROM v_sales_total WHERE transno = 'TR000001') = 4 THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'sale_total(''TR000001'') = 3284.70',
       CASE WHEN sale_total('TR000001') = 3284.70 THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'price is the one on the SALE DATE (PC0002 on TR000001 = 179.99, not 197.99)',
       CASE WHEN (SELECT unitprice FROM v_saleline WHERE transno = 'TR000001' AND prodcode = 'PC0002') = 179.99 THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'line total = quantity x price (PC0002: 10 x 179.99 = 1799.90)',
       CASE WHEN (SELECT linetotal FROM v_saleline WHERE transno = 'TR000001' AND prodcode = 'PC0002') = 1799.90 THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'no live line is missing a price',
       CASE WHEN (SELECT count(*) FROM v_saleline WHERE unitprice IS NULL) = 0 THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'sum of lines = sum of sale totals',
       CASE WHEN (SELECT sum(linetotal) FROM v_saleline) = (SELECT sum(total) FROM v_sales_total WHERE NOT is_deleted) THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'every deleted sale shows total 0',
       CASE WHEN (SELECT count(*) FROM v_sales_total WHERE is_deleted AND total <> 0) = 0 THEN 'PASS' ELSE 'FAIL' END;
