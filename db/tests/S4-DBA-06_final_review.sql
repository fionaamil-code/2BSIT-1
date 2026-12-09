-- S4-DBA-06: final database review. Read-only. Run as ONE statement, on:
--   (a) the team's live database, AND
--   (b) a brand-new empty Supabase project after "rebuild from migrations".
-- Every row must say PASS on both. Paste the result into docs/db-final-review.md.
SELECT n, check_name, COALESCE(detail, '-') AS detail,
       CASE WHEN ok THEN 'PASS' ELSE 'FAIL' END AS result
FROM (
    -- 1
    SELECT 1 AS n, 'Every table in public has Row Level Security ON (detail = tables that do not)' AS check_name,
           q.bad AS detail, q.bad IS NULL AS ok
      FROM (SELECT string_agg(c.relname::text, ', ') AS bad
              FROM pg_class c JOIN pg_namespace ns ON ns.oid = c.relnamespace
             WHERE ns.nspname = 'public' AND c.relkind IN ('r','p') AND NOT c.relrowsecurity) q
    UNION ALL
    -- 2
    SELECT 2, 'Every view in public uses security_invoker (detail = views that do not)',
           q.bad, q.bad IS NULL
      FROM (SELECT string_agg(c.relname::text, ', ') AS bad
              FROM pg_class c JOIN pg_namespace ns ON ns.oid = c.relnamespace
             WHERE ns.nspname = 'public' AND c.relkind = 'v'
               AND NOT ('security_invoker=true' = ANY (COALESCE(c.reloptions, ARRAY[]::text[])))) q
    UNION ALL
    -- 3
    SELECT 3, 'All 12 core tables have is_deleted + stamp (detail = tables missing one)',
           q.bad, q.bad IS NULL
      FROM (SELECT string_agg(t.tbl, ', ') AS bad
              FROM (VALUES ('employee'),('department'),('job'),('jobhistory'),('customer'),('sales'),
                           ('salesdetail'),('product'),('payment'),('pricehist'),('app_user'),('user_permission')) t(tbl)
             WHERE (SELECT count(*) FROM information_schema.columns col
                     WHERE col.table_schema = 'public' AND col.table_name = t.tbl
                       AND col.column_name IN ('is_deleted','stamp')) < 2) q
    UNION ALL
    -- 4
    SELECT 4, 'All 12 core tables have the stamp, hard-delete-block and audit triggers (detail = tables missing one)',
           q.bad, q.bad IS NULL
      FROM (SELECT string_agg(t.tbl, ', ') AS bad
              FROM (VALUES ('employee'),('department'),('job'),('jobhistory'),('customer'),('sales'),
                           ('salesdetail'),('product'),('payment'),('pricehist'),('app_user'),('user_permission')) t(tbl)
             WHERE (SELECT count(*) FROM pg_trigger g
                     WHERE NOT g.tgisinternal
                       AND g.tgrelid = ('public.' || t.tbl)::regclass
                       AND g.tgname IN (t.tbl || '_biu_stamp', t.tbl || '_bd_block', t.tbl || '_aiu_audit')) < 3) q
    UNION ALL
    -- 5
    SELECT 5, 'audit_log is append-only (protect trigger exists)',
           NULL, EXISTS (SELECT 1 FROM pg_trigger WHERE tgname = 'audit_log_protect_row')
    UNION ALL
    -- 6
    SELECT 6, 'Catalogue: 3 roles, 5 modules, 36 action rights, 5 module switches',
           'roles=' || (SELECT count(*) FROM app_role) || ' modules=' || (SELECT count(*) FROM app_module)
             || ' rights=' || (SELECT count(*) FROM app_right WHERE NOT is_module_switch)
             || ' switches=' || (SELECT count(*) FROM app_right WHERE is_module_switch),
           (SELECT count(*) FROM app_role) = 3 AND (SELECT count(*) FROM app_module) = 5
             AND (SELECT count(*) FROM app_right WHERE NOT is_module_switch) = 36
             AND (SELECT count(*) FROM app_right WHERE is_module_switch) = 5
    UNION ALL
    -- 7
    SELECT 7, 'No password hash was ever written to audit_log',
           NULL, NOT EXISTS (SELECT 1 FROM audit_log
                              WHERE old_values::text LIKE '%password_hash%' OR new_values::text LIKE '%password_hash%')
    UNION ALL
    -- 8
    SELECT 8, 'No live child row under a deleted parent (detail = how many)',
           (SELECT (SELECT count(*) FROM salesdetail d JOIN sales s ON s.transno = d.transno WHERE s.is_deleted AND NOT d.is_deleted)
                 + (SELECT count(*) FROM payment p JOIN sales s ON s.transno = p.transno WHERE s.is_deleted AND NOT p.is_deleted)
                 + (SELECT count(*) FROM jobhistory h JOIN employee e ON e.empno = h.empno WHERE e.is_deleted AND NOT h.is_deleted)
                 + (SELECT count(*) FROM pricehist ph JOIN product pr ON pr.prodcode = ph.prodcode WHERE pr.is_deleted AND NOT ph.is_deleted)
                 + (SELECT count(*) FROM sales s JOIN customer c ON c.custno = s.custno WHERE c.is_deleted AND NOT s.is_deleted))::text,
           (SELECT (SELECT count(*) FROM salesdetail d JOIN sales s ON s.transno = d.transno WHERE s.is_deleted AND NOT d.is_deleted)
                 + (SELECT count(*) FROM payment p JOIN sales s ON s.transno = p.transno WHERE s.is_deleted AND NOT p.is_deleted)
                 + (SELECT count(*) FROM jobhistory h JOIN employee e ON e.empno = h.empno WHERE e.is_deleted AND NOT h.is_deleted)
                 + (SELECT count(*) FROM pricehist ph JOIN product pr ON pr.prodcode = ph.prodcode WHERE pr.is_deleted AND NOT ph.is_deleted)
                 + (SELECT count(*) FROM sales s JOIN customer c ON c.custno = s.custno WHERE c.is_deleted AND NOT s.is_deleted)) = 0
    UNION ALL
    -- 9
    SELECT 9, 'Money agrees: lines = sale totals = Top Customers total; total - paid = balance',
           'lines=' || COALESCE((SELECT sum(linetotal) FROM v_saleline), 0)
             || ' balance=' || COALESCE((SELECT sum(balance) FROM v_sales_balance), 0),
           (SELECT COALESCE(sum(linetotal), 0) FROM v_saleline)
               = (SELECT COALESCE(sum(total), 0) FROM v_sales_total WHERE NOT is_deleted)
           AND (SELECT COALESCE(sum(linetotal), 0) FROM v_saleline)
               = (SELECT COALESCE(sum(total_sales), 0) FROM report_top_customers(NULL, NULL, 1000000))
           AND (SELECT COALESCE(sum(total) - sum(paid), 0) FROM v_sales_balance)
               = (SELECT COALESCE(sum(balance), 0) FROM v_sales_balance)
    UNION ALL
    -- 10
    SELECT 10, 'Functions exist (detail = missing ones)', q.bad, q.bad IS NULL
      FROM (SELECT string_agg(f.fname, ', ') AS bad
              FROM (VALUES ('audit_user'),('audit_stamp'),('set_app_user'),('price_as_of'),('product_prices_as_of'),
                           ('sale_total'),('report_employee_job_history'),('report_top_customers'),
                           ('report_top_products'),('report_top_sales'),('audit_log_search')) f(fname)
             WHERE NOT EXISTS (SELECT 1 FROM pg_proc p JOIN pg_namespace ns ON ns.oid = p.pronamespace
                                WHERE ns.nspname = 'public' AND p.proname = f.fname)) q
    UNION ALL
    -- 11
    SELECT 11, 'Views exist (detail = missing ones)', q.bad, q.bad IS NULL
      FROM (SELECT string_agg(v.vname, ', ') AS bad
              FROM (VALUES ('customer_active'),('product_active'),('employee_active'),('sales_active'),
                           ('v_product_current_price'),('v_valid_token'),
                           ('v_employee_current_job'),('v_employee_job_timeline'),('v_user_employee'),
                           ('v_saleline'),('v_sales_total'),('v_sales_balance'),('v_customer_balance'),
                           ('v_report_product_master'),('v_report_active_employees'),('v_report_all_employees')) v(vname)
             WHERE NOT EXISTS (SELECT 1 FROM pg_class c JOIN pg_namespace ns ON ns.oid = c.relnamespace
                                WHERE ns.nspname = 'public' AND c.relkind = 'v' AND c.relname = v.vname)) q
    UNION ALL
    -- 12
    SELECT 12, 'Sprint 3 and 4 indexes/constraints exist (detail = missing ones)', q.bad, q.bad IS NULL
      FROM (SELECT string_agg(i.iname, ', ') AS bad
              FROM (VALUES ('jobhistory_emp_effdate_uq'),('app_user_empno_uq'),('employee_lastname_trgm_idx'),
                           ('payment_transno_idx'),('sales_salesdate_idx'),('audit_log_table_at_idx')) i(iname)
             WHERE NOT EXISTS (SELECT 1 FROM pg_indexes x WHERE x.schemaname = 'public' AND x.indexname = i.iname)) q
) r
ORDER BY n;
