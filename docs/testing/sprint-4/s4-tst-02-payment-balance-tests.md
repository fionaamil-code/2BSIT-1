# Sprint 4 – Payment and Balance Tests

**Project:** Hope, Inc. ERP  **Sprint:** 4  **Role:** QA / Tester  **Tester:** `<name>`  **Build/Date:** `<build>` / `<date>`
**Design reference:** S4 M3 Sale details and payment summary, M5 Record payment, M6 Balances

**Test data:** T-001 Acme $234.50, paid $100.00 (OR-001), balance $134.50. T-002 Globex $140.00 paid. T-003 Initech $510.00 unpaid. Totals: $884.50 / $240.00 / $644.50.

| ID | Test case | Steps | Expected result | Result | Notes |
|----|-----------|-------|-----------------|--------|-------|
| PAY-01 | Payment summary | Open T-001. | Total $234.50, Paid $100.00, Balance $134.50, status Partly paid. OR-001 listed. | ☐ | |
| PAY-02 | Record payment dialog | Select Record payment. | OR number OR-002 (automatic), payment date, amount. Shows "balance $134.50". | ☐ | |
| PAY-03 | Full payment | Enter 134.50. Save. | Balance $0.00. Status becomes Paid. OR-002 listed. | ☐ | |
| PAY-04 | Partial payment | On T-003, pay $200.00. | Paid $200.00, Balance $310.00, status Partly paid. | ☐ | |
| PAY-05 | Overpayment | Enter an amount above the balance. | Error: "The amount cannot be more than the balance." Nothing saved. | ☐ | |
| PAY-06 | Zero or negative amount | Enter 0 and -5. | Rejected with an error. | ☐ | |
| PAY-07 | Non-numeric amount | Enter text. | Rejected with an error. | ☐ | |
| PAY-08 | Missing date | Clear the payment date. Save. | Error under the field. | ☐ | |
| PAY-09 | OR number is automatic | Try to edit the OR number. | Read-only. Numbers are sequential with no duplicates. | ☐ | |
| PAY-10 | Status: Unpaid | Check a sale with no payments. | Status Unpaid, Paid $0.00. | ☐ | |
| PAY-11 | Sale total changes after payment | Add a line to a sale that already has a payment. | Balance and status recalculate. Behavior matches requirement. Record actual result. | ☐ | |
| PAY-12 | Balances: By transaction | Open Balances. | T-001, T-002, T-003 with Total, Paid, Balance, Status (Partly paid / Paid / Unpaid). | ☐ | |
| PAY-13 | Balances: By customer | Check the By customer table. | One row per customer. Values equal the sum of that customer's sales. | ☐ | |
| PAY-14 | Grand totals | Check the All customers row. | Total sales, Paid and Balance equal the sum of the rows ($884.50 / $240.00 / $644.50 on the sample data). | ☐ | |
| PAY-15 | Deleted sales excluded | Delete a sale, then open Balances. | The deleted sale is not counted. Totals update. | ☐ | |
| PAY-16 | Balances match Sale details | Compare Balances with each Sale details page. | Same Total, Paid and Balance. | ☐ | |
| PAY-17 | Rounding | Pay $33.33 on a sale of $100.00 three times. | Amounts add exactly. No rounding errors. | ☐ | |
| PAY-18 | Rights | Test Record payment with a user who lacks the right. | Button hidden. Server refuses a direct request. | ☐ | |

**Summary:** Passed ___ / Failed ___ / Blocked ___  **Bugs raised:** `<IDs>`
