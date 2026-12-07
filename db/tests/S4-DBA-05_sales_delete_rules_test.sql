-- S4-DBA-05: delete rules for sales with details or payments. Run AFTER 0017.
-- HOW TO RUN: paste the WHOLE file in Supabase > SQL Editor > Run.
-- HOW TO READ THE RESULT: the editor ends with a red message that starts with
-- "TEST REPORT". That is NORMAL - it is how this test reports AND how it
-- undoes everything it did, so nothing is left in your database.
--   PASS = good.   FAIL = problem.   P0001 = "blocked by a rule" (what we want).
DO $test$
DECLARE
    t     RECORD;
    got   TEXT;
    rpt   TEXT := '';
    fails INT  := 0;
BEGIN
    FOR t IN
        SELECT * FROM (VALUES
            (1,  'sale TR000001 has active lines and payments -> soft delete blocked', $q$UPDATE sales SET is_deleted = TRUE WHERE transno = 'TR000001'$q$, 'P0001'),
            (2,  'hard DELETE of a sale is blocked', $q$DELETE FROM sales WHERE transno = 'TR000001'$q$, 'P0001'),
            (3,  'hard DELETE of a sale line is blocked', $q$DELETE FROM salesdetail WHERE transno = 'TR000001'$q$, 'P0001'),
            (4,  'hard DELETE of a payment is blocked', $q$DELETE FROM payment WHERE orno = 'OR000001'$q$, 'P0001'),
            (5,  'create throw-away sale TRZ00010', $q$INSERT INTO sales (transno,salesdate,custno,empno) VALUES ('TRZ00010', CURRENT_DATE, 'C0001', '00005')$q$, 'OK'),
            (6,  'add one line: 1 x AD0001', $q$INSERT INTO salesdetail (transno,prodcode,quantity) VALUES ('TRZ00010','AD0001',1)$q$, 'OK'),
            (7,  'add one payment of 10', $q$INSERT INTO payment (orno,paydate,amount,transno) VALUES ('ORZ00010', CURRENT_DATE, 10, 'TRZ00010')$q$, 'OK'),
            (8,  'a payment of 0 is refused', $q$INSERT INTO payment (orno,paydate,amount,transno) VALUES ('ORZ00011', CURRENT_DATE, 0, 'TRZ00010')$q$, '23514'),
            (9,  'a payment for a sale that does not exist is refused', $q$INSERT INTO payment (orno,paydate,amount,transno) VALUES ('ORZ00012', CURRENT_DATE, 5, 'TRNOPE99')$q$, '23503'),
            (10, 'check: balance = line total - payment, status Partial', $q$SELECT 1/count(*) FROM (SELECT 1) x WHERE EXISTS (SELECT 1 FROM v_sales_balance WHERE transno='TRZ00010' AND total = round(price_as_of('AD0001', CURRENT_DATE),2) AND paid = 10 AND balance = total - 10 AND pay_status = 'Partial')$q$, 'OK'),
            (11, 'sale has an active line AND a payment -> blocked', $q$UPDATE sales SET is_deleted = TRUE WHERE transno = 'TRZ00010'$q$, 'P0001'),
            (12, 'soft-delete the line', $q$UPDATE salesdetail SET is_deleted = TRUE WHERE transno = 'TRZ00010'$q$, 'OK'),
            (13, 'sale still has an active PAYMENT -> still blocked', $q$UPDATE sales SET is_deleted = TRUE WHERE transno = 'TRZ00010'$q$, 'P0001'),
            (14, 'soft-delete the payment', $q$UPDATE payment SET is_deleted = TRUE WHERE orno = 'ORZ00010'$q$, 'OK'),
            (15, 'now the sale can be soft-deleted', $q$UPDATE sales SET is_deleted = TRUE WHERE transno = 'TRZ00010'$q$, 'OK'),
            (16, 'check: sale stamp starts with DELETE', $q$SELECT 1/count(*) FROM (SELECT 1) x WHERE EXISTS (SELECT 1 FROM sales WHERE transno='TRZ00010' AND is_deleted AND stamp LIKE 'DELETE %')$q$, 'OK'),
            (17, 'check: deleted sale shows total 0 in v_sales_total', $q$SELECT 1/count(*) FROM (SELECT 1) x WHERE EXISTS (SELECT 1 FROM v_sales_total WHERE transno='TRZ00010' AND is_deleted AND total = 0)$q$, 'OK'),
            (18, 'check: deleted sale is hidden from v_sales_balance and sales_active', $q$SELECT 1/count(*) FROM (SELECT 1) x WHERE NOT EXISTS (SELECT 1 FROM v_sales_balance WHERE transno='TRZ00010') AND NOT EXISTS (SELECT 1 FROM sales_active WHERE transno='TRZ00010')$q$, 'OK'),
            (19, 'restore the sale', $q$UPDATE sales SET is_deleted = FALSE WHERE transno = 'TRZ00010'$q$, 'OK'),
            (20, 'check: sale stamp starts with RESTORE', $q$SELECT 1/count(*) FROM (SELECT 1) x WHERE EXISTS (SELECT 1 FROM sales WHERE transno='TRZ00010' AND NOT is_deleted AND stamp LIKE 'RESTORE %')$q$, 'OK'),
            (21, 'check: audit_log recorded the DELETE of the sale', $q$SELECT 1/count(*) FROM (SELECT 1) x WHERE EXISTS (SELECT 1 FROM audit_log WHERE table_name='sales' AND record_key='TRZ00010' AND action='DELETE')$q$, 'OK'),
            (22, 'product AD0001 is on active sale lines -> cannot be deleted', $q$UPDATE product SET is_deleted = TRUE WHERE prodcode = 'AD0001'$q$, 'P0001')
        ) AS v(n, label, stmt, expected)
        ORDER BY n
    LOOP
        got := 'OK';
        BEGIN
            EXECUTE t.stmt;
        EXCEPTION WHEN OTHERS THEN
            got := SQLSTATE;
        END;
        IF got = t.expected THEN
            rpt := rpt || E'\n  PASS  ' || lpad(t.n::text, 2) || '  ' || t.label;
        ELSE
            fails := fails + 1;
            rpt := rpt || E'\n  FAIL  ' || lpad(t.n::text, 2) || '  ' || t.label
                       || '  (expected ' || t.expected || ', got ' || got || ')';
        END IF;
    END LOOP;
    RAISE EXCEPTION E'TEST REPORT: % failed. (Everything was rolled back automatically.)%', fails, rpt;
END
$test$;
