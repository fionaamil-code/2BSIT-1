-- S3-DBA-06 / S4-DBA-06: row counts of every table, to prove a restore (or a rebuild
-- from migrations) is complete. Run it on the ORIGINAL database and on the RESTORED
-- one: the two result tables must be identical. Read-only. Run as ONE statement.
SELECT 'employee'           AS table_name, count(*) AS row_count FROM employee
UNION ALL SELECT 'department',          count(*) FROM department
UNION ALL SELECT 'job',                 count(*) FROM job
UNION ALL SELECT 'jobhistory',          count(*) FROM jobhistory
UNION ALL SELECT 'customer',            count(*) FROM customer
UNION ALL SELECT 'product',             count(*) FROM product
UNION ALL SELECT 'pricehist',           count(*) FROM pricehist
UNION ALL SELECT 'sales',               count(*) FROM sales
UNION ALL SELECT 'salesdetail',         count(*) FROM salesdetail
UNION ALL SELECT 'payment',             count(*) FROM payment
UNION ALL SELECT 'app_role',            count(*) FROM app_role
UNION ALL SELECT 'app_module',          count(*) FROM app_module
UNION ALL SELECT 'app_right',           count(*) FROM app_right
UNION ALL SELECT 'app_user',            count(*) FROM app_user
UNION ALL SELECT 'user_permission',     count(*) FROM user_permission
UNION ALL SELECT 'password_reset_token',count(*) FROM password_reset_token
UNION ALL SELECT 'audit_log',           count(*) FROM audit_log
ORDER BY table_name;
