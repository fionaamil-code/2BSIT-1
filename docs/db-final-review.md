# Database final review (S4-DBA-06)

Owner: Dollesin (DB Admin) · Platform: Supabase (PostgreSQL) · Date of review: 12/08/2026

## 1. How to rebuild the database from the migrations

Never rebuild on the team's live database. Use a NEW empty Supabase project.

1. Supabase → New project (free). Copy its **Session pooler** connection string.
2. In VS Code open `.env` and put that string in `DATABASE_URL` (write the old one down first!).
3. Run the migration runner exactly like you did for every earlier migration (`node migrate.mjs`, or the npm script in the README). It applies `0000` … `0019` in order.
4. Run `db/tests/S4-DBA-06_final_review.sql` in the new project's SQL Editor. All 12 rows must say PASS.
5. Run `db/tests/S3-DBA-06_row_counts.sql` on the new and on the live project and compare (the new one has the migration seed data only, so counts of users/audit_log differ; HOPE tables must match the professor's file).
6. Put the OLD `DATABASE_URL` back in `.env`.

Result: ☒ rebuilt OK  ☒ review all PASS  Date: 12/08/2026  Notes: Rebuilt on a new empty project: 20 migrations applied, final review 12/12 PASS.

## 2. Backup and restore

- Backup: `powershell -ExecutionPolicy Bypass -File db/backup.ps1` → `db/backups/hope_YYYYMMDD_HHMM.sql` (never commit it).
- Restore (only into an EMPTY database): `powershell -ExecutionPolicy Bypass -File db/restore.ps1 -BackupFile <file> -TargetUrl "<url>"`.
- Proof: row counts of the original and the restored database are identical.

Result: ☒ backup made  ☒ restored into a second project ☒ counts match  Date: 12/08/2026

## 3. What is in the database

| Group | Objects |
|---|---|
| HOPE tables (10) | employee, department, job, jobhistory, customer, product, pricehist, sales, salesdetail, payment |
| Account tables | app_role, app_module, app_right, app_user (+ empno link), user_permission, password_reset_token |
| Audit | audit_log (append-only), audit_user(), audit_stamp(), set_app_user() |
| Active-row views | customer_active, product_active, employee_active, sales_active, … (one per HOPE table) |
| HR | v_employee_current_job, v_employee_job_timeline, v_user_employee |
| Pricing | price_as_of(), product_prices_as_of(), v_product_current_price |
| Sales | v_saleline, v_sales_total, sale_total(), v_sales_balance, v_customer_balance |
| Reports | v_report_product_master, v_report_active_employees, v_report_all_employees, report_employee_job_history(), report_top_customers(), report_top_products(), report_top_sales() |
| Audit viewer | audit_log_search() |

## 4. Rules the database enforces

- Soft delete only: hard DELETE and TRUNCATE are blocked; `is_deleted` + `stamp` on every table.
- A parent cannot be soft-deleted while it has live children (customer→sales, product→prices/lines, employee→history/sales/account, department/job→history, sale→lines/payments).
- Every change is logged in `audit_log` with who, when, old and new values; password hashes are never logged.
- Allowed values: payterm COD/30D/45D; unit pc/ea/mtr/pkg/ltr; payment amount > 0; salary ≥ 0; separation date ≥ hire date.
- One live job-history row per employee per effective date; one live account per employee.
- Row Level Security ON for every table; all views use `security_invoker`.

## 5. Migration list

0000 smoke test · 0001 base tables · 0002 users/roles/rights · 0003 password reset token · 0004 seed roles/modules/rights/superadmins · 0005 audit_user · 0006 customer/product indexes · 0007 price as of · 0008 validation constraints · 0009 demo data · **0010 employee current job view (S3-DBA-01, yours) · 0011 employee job timeline view · 0012 job history validation · 0013 link app_user ↔ employee · 0014 HR demo data · 0015 HR indexes · 0016 sales totals · 0017 payment balance · 0018 report queries · 0019 audit log search**

## 6. Known limits (honest list)

- `stamp` keeps only the latest action; the full history is in `audit_log`.
- The database does not know who may run a report or open the audit viewer; the server must check rights/role first.
- Restoring a deleted child row under a deleted parent is not blocked by the database.
- Backups contain personal data (salaries, birth dates): keep them off GitHub.
