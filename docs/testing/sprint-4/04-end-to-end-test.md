# Sprint 4 – End-to-End Test

**Project:** Hope, Inc. ERP  **Sprint:** 4  **Role:** QA / Tester  **Tester:** `<name>`  **Build/Date:** `<build>` / `<date>`
**Flow:** register → approve → assign rights → log in → sell → pay → run reports

**Preconditions:** A clean test database with sample customers, products with prices, and employees. One active Superadmin. Use a brand-new email for the new account: `<new account email>`.

| Step | Actor | Action | Expected result | Result | Evidence |
|------|-------|--------|-----------------|--------|----------|
| 1 | New user | Open Register. Fill all fields with valid details. Submit. | Account created as Pending. Notice that a Superadmin must approve. | ☐ | |
| 2 | New user | Try to log in. | Login refused (Pending). | ☐ | |
| 3 | Superadmin | Log in. User Management shows "1 account is waiting for approval". | Banner and Pending (1) tab shown. | ☐ | |
| 4 | Superadmin | Approve the account. Confirm. | Account becomes Active as User. | ☐ | |
| 5 | Superadmin | Open Rights for the new user. Tick Sales (all), Customer: none, and Reports: Top Customers and Top Sales. Save rights. | "Rights saved". "n of 36" count is correct. Audit log entry created. | ☐ | |
| 6 | New user | Log in. | Main page opens. Only Sales and Reports in the menu and tiles. | ☐ | |
| 7 | New user | Open Sales. Select New sale. Choose customer, employee and date. Save. | New sale created with the next T-number, total $0.00. | ☐ | |
| 8 | New user | Open Details. Add two line items. | Unit prices come from the price history as of the sales date. Total is correct. | ☐ | |
| 9 | New user | Record a partial payment. | OR number assigned. Status Partly paid. Balance correct. | ☐ | |
| 10 | New user | Record the remaining payment. | Status Paid. Balance $0.00. | ☐ | |
| 11 | New user | Open Balances. | The sale shows in By transaction and By customer with correct figures. | ☐ | |
| 12 | New user | Open Reports. | Only Top Customers and Top Sales tabs are available. | ☐ | |
| 13 | New user | Run Top Customers and Top Sales for the sale date. | The new sale and customer appear with correct amounts. | ☐ | |
| 14 | New user | Save one report as PDF. | PDF matches the screen. | ☐ | |
| 15 | New user | Try a forbidden action (open Customers by URL). | Refused. | ☐ | |
| 16 | Superadmin | Open Audit Log. Filter by the date. | Entries for approval, rights change and the new sale (ADD) are present. | ☐ | |
| 17 | Superadmin | Block the new user. | Status Blocked. The new user can no longer log in. | ☐ | |

**Overall result:** Pass / Fail  **Steps failed:** `<list>`  **Bugs raised:** `<IDs>`
