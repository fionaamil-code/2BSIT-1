# Sprint 2 – Product and Price History Test Cases

**Project:** Hope, Inc. ERP  **Sprint:** 2  **Role:** QA / Tester  **Tester:** `<name>`  **Build/Date:** `<build>` / `<date>`
**Design reference:** S2 M3 Product list, S2 M4 Price history

**Test data:** P-001 Industrial Widget A ($13.75), P-002 Steel Bracket Heavy ($48.50), P-003 Lubricant Oil 5L ($28.00, effective 2026-02-01), P-004 Safety Gloves XL (Inactive, no price), P-005 Copper Wire 2.5mm ($2.35)

| ID | Test case | Steps | Expected result | Role | Result | Notes |
|----|-----------|-------|-----------------|------|--------|-------|
| PRD-01 | List columns | Open Products as Admin. | Prod code, Description, Unit, Current price, Status, Stamp, Actions. | Admin | ☐ | |
| PRD-02 | User view | Open Products as User. | Active rows only. No Status or Stamp. | User | ☐ | |
| PRD-03 | Tab counts | Check tabs. | Active (4), Inactive (1), All (5). | Admin | ☐ | |
| PRD-04 | Current price shown | Check P-003. | Current price is $28.00. | Admin | ☐ | |
| PRD-05 | No price shown | Check P-004. | Current price shows "—". | Admin | ☐ | |
| PRD-06 | Add product | Select Add product, fill the form, Save. | New product saved, Active, Stamp CREATED. Prod code assigned automatically. | Admin | ☐ | |
| PRD-07 | Required fields | Save with empty Description. | Error under the field. Nothing saved. | Admin | ☐ | |
| PRD-08 | Edit product | Edit P-002 description. Save. | Saved. Stamp EDITED with user and time. | Admin | ☐ | |
| PRD-09 | Search | Search "Copper". | Only P-005 shown. | Admin | ☐ | |
| PRD-10 | Open price history | Select Prices on P-003. | Dialog "Price history — P-003", Lubricant Oil 5L, Unit: can, Current price $28.00 effective 2026-02-01. | Admin | ☐ | |
| PRD-11 | Add price | Select Add price. Enter a new date and amount. Save. | New row added. Current price updates to the row with the latest effective date. | Admin | ☐ | |
| PRD-12 | Same effective date | Add a price with an effective date that already exists. | Rejected with a clear error (or per requirement). Record actual result. | Admin | ☐ | |
| PRD-13 | Invalid amount | Enter 0, a negative number and text as the unit price. | Rejected with an error under the field. | Admin | ☐ | |
| PRD-14 | Edit price | Edit the P-003 price row. Save. | Saved. Stamp EDITED. Current price recalculated. | Admin | ☐ | |
| PRD-15 | Delete price | Delete a non-current price row. | Row hidden from Users, Inactive for Admin. Current price unchanged. | Admin | ☐ | |
| PRD-16 | Delete the current price | Delete the newest price row. | Current price falls back to the previous valid price (or "—" if none). | Admin | ☐ | |
| PRD-17 | Close dialog | Select Close and press Esc. | Dialog closes both ways. | Admin | ☐ | |
| PRD-18 | Future-dated price | Add a price with a future effective date. | Current price does not change until that date. | Admin | ☐ | |

**Summary:** Passed ___ / Failed ___ / Blocked ___  **Bugs raised:** `<IDs>`
