# Sprint 2 – Customer Module Test Cases

**Project:** Hope, Inc. ERP  **Sprint:** 2  **Role:** QA / Tester  **Tester:** `<name>`  **Build/Date:** `<build>` / `<date>`
**Design reference:** S2 M1 Customer list, S2 M2 Customer form, S2 M5 Empty, error and delete states

**Test data:** C-001 Acme Corporation (Net 30), C-002 Globex Industries (Net 45), C-003 Initech LLC (COD), C-004 Umbrella Corp (Inactive), C-005 Stark Enterprises (Net 15)

| ID | Test case | Steps | Expected result | Role | Result | Notes |
|----|-----------|-------|-----------------|------|--------|-------|
| CUS-01 | List shows all columns for Admin | Log in as Admin. Open Customers. | Columns: Cust no, Customer name, Address, Pay terms, Status, Stamp, Actions. | Admin | ☐ | |
| CUS-02 | List hides Status and Stamp for User | Log in as User with customer rights. Open Customers. | Only active rows shown. No Status or Stamp columns. No status tabs. | User | ☐ | |
| CUS-03 | Tab counts | Open Customers as Admin. | Active (4), Inactive (1), All (5). | Admin | ☐ | |
| CUS-04 | Tab filtering | Select Active, Inactive, then All. | Rows match the tab. C-004 appears only under Inactive and All. | Admin | ☐ | |
| CUS-05 | Search by name | Type "Acme" in Search customers. | Only C-001 is shown. | Admin | ☐ | |
| CUS-06 | Search with no match | Type "zzz". | Empty list message, no error. | Admin | ☐ | |
| CUS-07 | Add dialog opens | Select Add customer. | Customer number shows C-006 (assigned automatically), read-only. Status and stamp note is shown. | Admin | ☐ | |
| CUS-08 | Add valid customer | Fill name, address, payment terms. Select Save customer. | Customer saved as C-006, Active, Stamp CREATED with user and time. List and counts update. | Admin | ☐ | |
| CUS-09 | Required name | Leave Customer name empty. Save. | Error under the field: "Enter the customer name." Nothing saved. | Admin | ☐ | |
| CUS-10 | Required payment terms | Leave Payment terms unselected. Save. | Error under the field: "Choose the payment terms." Nothing saved. | Admin | ☐ | |
| CUS-11 | Customer number cannot be edited | Try to type in the Customer number field. | Field is read-only. | Admin | ☐ | |
| CUS-12 | Edit customer | Edit C-003, change Pay terms to Net 30. Save. | Change saved. Stamp shows EDITED with current user and time. | Admin | ☐ | |
| CUS-13 | Cancel edit | Open Edit, change a value, select Cancel. | Dialog closes. No change saved. | Admin | ☐ | |
| CUS-14 | Esc closes dialog | Open Add customer. Press Esc. | Dialog closes. | Admin | ☐ | |
| CUS-15 | Empty list state | With no customers, open Customers. | "No customers yet" and an Add customer button. | Admin | ☐ | |
| CUS-16 | Payment terms drop-down | Open the Payment terms drop-down. | Valid terms listed (Net 15, Net 30, Net 45, COD, Prepaid). | Admin | ☐ | |
| CUS-17 | Action names | Review all buttons. | Names are Add, Edit, Delete, Restore, Save, Cancel only. | Admin | ☐ | |
| CUS-18 | Duplicate name | Add a customer with the same name as C-001. | Behavior matches the requirement (accepted or clear error). Record actual result. | Admin | ☐ | |

**Summary:** Passed ___ / Failed ___ / Blocked ___  **Bugs raised:** `<IDs>`
