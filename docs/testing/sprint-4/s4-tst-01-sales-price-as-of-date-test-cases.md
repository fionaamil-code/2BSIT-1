# Sprint 4 – Sales Transaction and Price-as-of-Date Test Cases

**Project:** Hope, Inc. ERP  **Sprint:** 4  **Role:** QA / Tester  **Tester:** `<name>`  **Build/Date:** `<build>` / `<date>`
**Design reference:** S4 M1 Sales list, M2 New sale, M3 Sale details, M4 Add line item

**Test data:** T-001 (2026-10-01, Acme, Juan Reyes, $234.50), T-002 ($140.00), T-003 ($510.00), T-004 (Inactive). P-003 Lubricant Oil 5L has $28.00 effective 2026-02-01.

| ID | Test case | Steps | Expected result | Role | Result | Notes |
|----|-----------|-------|-----------------|------|--------|-------|
| SAL-01 | Sales list columns | Open Sales as Admin. | Trans no, Sales date, Customer, Employee, Total, Status, Stamp, Actions. | Admin | ☐ | |
| SAL-02 | User view | Open Sales as User. | Active rows only. No Status or Stamp. | User | ☐ | |
| SAL-03 | Tab counts | Check tabs. | All (4), Active (3), Inactive (1). | Admin | ☐ | |
| SAL-04 | New sale form | Select New sale. | Transaction number T-005 (automatic). Sales date, Customer and Employee fields. Note: add products on the next screen. | Admin | ☐ | |
| SAL-05 | Required fields | Save without a customer or employee. | Errors under the fields. Nothing saved. | Admin | ☐ | |
| SAL-06 | Save sale | Fill all fields. Save. | Sale T-005 created, total $0.00, Active, Stamp CREATED. | Admin | ☐ | |
| SAL-07 | Drop-downs list active records only | Open the Customer and Employee drop-downs. | Deleted customers and employees are not listed. | Admin | ☐ | |
| SAL-08 | Sale details | Open Details for T-001. | Header: date, customer, salesperson. Line items table. Payment summary. | Admin | ☐ | |
| SAL-09 | Add line: price as of date | On T-001 (sales date 2026-10-01), add P-003, quantity 5. | Unit price $28.00. Line total $140.00. | Admin | ☐ | |
| SAL-10 | Unit price cannot be typed | Try to edit the Unit price field. | Field is read-only, with a note that the price comes from the price history. | Admin | ☐ | |
| SAL-11 | Total recalculates | After SAL-09, check the sale Total. | Total equals the sum of active lines ($234.50 + $140.00 = $374.50). | Admin | ☐ | |
| SAL-12 | Price before first price date | Add a sale dated 2026-01-01 and add P-003. | Blocked with a clear message (no price in force on that date). | Admin | ☐ | |
| SAL-13 | New price does not change old lines | Add a new P-003 price effective 2026-11-01. Open T-001. | Old lines keep their original unit price. | Admin | ☐ | |
| SAL-14 | New price applies to new dates | Create a sale dated on or after 2026-11-01 and add P-003. | Unit price is the new price. | Admin | ☐ | |
| SAL-15 | Quantity validation | Enter 0, a negative number, a decimal and text. | Rejected with an error under the field. | Admin | ☐ | |
| SAL-16 | Edit line | Edit quantity on a line. | Line total and sale Total recalculate. Stamp EDITED. | Admin | ☐ | |
| SAL-17 | Delete line | Delete a line. | Line becomes Inactive for Admin. Total recalculates without it. | Admin | ☐ | |
| SAL-18 | Edit sale | Edit customer or date on a sale. | Saved. If the date changes, check how unit prices are handled and record the result. | Admin | ☐ | |
| SAL-19 | Delete sale | Delete T-003. | Confirmation, then Inactive, DELETED stamp, Restore button. Hidden from Users. | Admin | ☐ | |
| SAL-20 | Restore sale | Restore T-004. | Active again. Lines and total intact. | Admin | ☐ | |
| SAL-21 | Delete sale with payments | Delete a sale that has payments. | Blocked or handled per requirement. Record actual result. | Admin | ☐ | |
| SAL-22 | Rights: sale actions | Test Add / Edit / Delete Sale and Sale Detail with each right off. | UI hidden and server refuses. View Sale Details right is required to open Details. | User | ☐ | |
| SAL-23 | Search | Search "Acme". | Only matching sales shown. | Admin | ☐ | |

**Summary:** Passed ___ / Failed ___ / Blocked ___  **Bugs raised:** `<IDs>`
