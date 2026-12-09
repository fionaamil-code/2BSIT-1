# Sprint 4 – Full Regression Test (All Modules)

**Project:** Hope, Inc. ERP  **Sprint:** 4  **Role:** QA / Tester  **Tester:** `<name>`  **Build/Date:** `<final build>` / `<date>`
**Method:** Rerun the key cases of every module on the final build. Detailed cases are in the earlier files; this list is the checkpoint set.

| ID | Module | Check | Detailed cases | Result | Notes |
|----|--------|-------|----------------|--------|-------|
| REG-01 | Accounts (S1) | Log in, Register, Forgot and Reset password. | sprint-2/05 REG1-01 to 16 | ☐ | |
| REG-02 | Accounts (S1) | Main page menu and tiles follow rights. | REG1-17, 18 | ☐ | |
| REG-03 | User Management (S1) | Add, Edit, Approve, Block, Unblock, last-Superadmin guard. | REG1-19 to 26 | ☐ | |
| REG-04 | Rights (S1) | Rights dialog with all 36 rights, All / None, save, audit entry. | REG1-24, 25, PER-12, 13 | ☐ | |
| REG-05 | Customers (S2) | Add, Edit, Delete, Restore, search, tabs, error messages. | sprint-2/01 CUS-01 to 18 | ☐ | |
| REG-06 | Products (S2) | Add, Edit, Delete, Restore, current price. | sprint-2/02 PRD-01 to 09 | ☐ | |
| REG-07 | Price history (S2) | Add, Edit, Delete price, current price logic. | PRD-10 to 18 | ☐ | |
| REG-08 | Soft delete (S2) | Hide from User, Restore, delete blocked by active children. | sprint-2/03 DEL-01 to 16 | ☐ | |
| REG-09 | Permissions (S2) | Per-right UI and server checks for customer and product. | sprint-2/04 PER-01 to 16 | ☐ | |
| REG-10 | Departments (S3) | Add, Edit, Delete, Restore, tabs, search. | Design S3 M1 | ☐ | |
| REG-11 | Jobs (S3) | Add (automatic J-code), Edit, Delete, Restore. | Design S3 M2 | ☐ | |
| REG-12 | Employees (S3) | Add, Edit, Delete, Restore. Separation date cannot be before hire date. Separated is not the same as Inactive. | Design S3 M3, M4 | ☐ | |
| REG-13 | Employee profile (S3) | Profile details and Job history timeline (newest first, Current badge). | Design S3 M5 | ☐ | |
| REG-14 | Job history (S3) | Add, Edit, Delete. No two entries with the same effective date. Latest date is current. | Design S3 M6 | ☐ | |
| REG-15 | Job history rights (S3) | Without View Job History right, a notice shows instead of the timeline. | Design S3 M7 | ☐ | |
| REG-16 | Sales (S4) | New sale, lines, totals, price as of sales date. | sprint-4/01 SAL-01 to 23 | ☐ | |
| REG-17 | Payments (S4) | Record payment, overpayment blocked, status, balances. | sprint-4/02 PAY-01 to 18 | ☐ | |
| REG-18 | Reports (S4) | All seven reports, filters, rights, Print and PDF. | sprint-4/03 RPT-01 to 27 | ☐ | |
| REG-19 | Audit log (S4) | Superadmin only. Filters. Before/after details. Read-only. | Design S4 M14 | ☐ | |
| REG-20 | Audit log (S4) | Admin and User cannot open the Audit Log (menu and direct URL). | — | ☐ | |
| REG-21 | Cross-module | A deleted customer, product or employee no longer appears in Sales drop-downs. | — | ☐ | |
| REG-22 | Cross-module | Rights changes show up in menus, tiles and server checks in every module. | — | ☐ | |
| REG-23 | Bugs from earlier sprints | Retest every bug marked Verified in Sprint 2 and Sprint 3. | sprint-2/06 | ☐ | |
| REG-24 | General UI | Action names (Add, Edit, Delete, Restore, Save, Cancel), visible focus, Esc closes dialogs. | — | ☐ | |

**Summary:** Passed ___ / Failed ___ / Blocked ___  **New regressions:** `<bug IDs>`
