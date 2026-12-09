-- S4-DBA-03: report queries. Run AFTER 0018. Read-only.
-- Run as ONE statement. Every row of the result must say PASS.
SELECT 'Top Customers / Products / Sales give the SAME grand total (Student Guide "Try it")' AS check_name,
       CASE WHEN (SELECT sum(total_sales)  FROM report_top_customers(NULL, NULL, 100000))
               = (SELECT sum(sales_amount) FROM report_top_products (NULL, NULL, 100000))
             AND (SELECT sum(total_sales)  FROM report_top_customers(NULL, NULL, 100000))
               = (SELECT sum(total)        FROM report_top_sales    (NULL, NULL, 100000))
            THEN 'PASS' ELSE 'FAIL' END AS result
UNION ALL
SELECT 'Top N limits the rows (Top 3 customers = 3 rows)',
       CASE WHEN (SELECT count(*) FROM report_top_customers(NULL, NULL, 3)) = 3 THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'ranking starts at 1 and is sorted by amount',
       CASE WHEN (SELECT min(rank_no) FROM report_top_products(NULL, NULL, 5)) = 1
             AND (SELECT sales_amount FROM report_top_products(NULL, NULL, 5) WHERE rank_no = 1)
              >= (SELECT sales_amount FROM report_top_products(NULL, NULL, 5) WHERE rank_no = 2)
            THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'date range works: 2010 sales are fewer than all sales',
       CASE WHEN (SELECT sum(total) FROM report_top_sales('2010-01-01', '2010-12-31', 100000))
               < (SELECT sum(total) FROM report_top_sales(NULL, NULL, 100000)) THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'date range with no sales returns no rows',
       CASE WHEN (SELECT count(*) FROM report_top_sales('1999-01-01', '1999-12-31', 10)) = 0 THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'Top Sales #1 is the biggest sale',
       CASE WHEN (SELECT total FROM report_top_sales(NULL, NULL, 1)) = (SELECT max(total) FROM v_sales_total WHERE NOT is_deleted) THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'Active Employees all have NO separation date',
       CASE WHEN (SELECT count(*) FROM employee e JOIN v_report_active_employees r ON r.empno = e.empno WHERE e.sepdate IS NOT NULL) = 0 THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'All Employees = Active + Separated',
       CASE WHEN (SELECT count(*) FROM v_report_all_employees)
               = (SELECT count(*) FROM v_report_active_employees)
               + (SELECT count(*) FROM v_report_all_employees WHERE employment_status = 'Separated') THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'Employee 00007 job history: newest row is VP and marked current',
       CASE WHEN (SELECT jobcode FROM report_employee_job_history('00007') LIMIT 1) = 'VP'
             AND (SELECT is_current FROM report_employee_job_history('00007') LIMIT 1) THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'Product Master List shows every live product',
       CASE WHEN (SELECT count(*) FROM v_report_product_master) = (SELECT count(*) FROM product_active) THEN 'PASS' ELSE 'FAIL' END;
