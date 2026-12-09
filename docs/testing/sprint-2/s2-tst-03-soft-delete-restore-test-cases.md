# Sprint 2 – Soft Delete and Restore Tests

**Project:** Hope, Inc. ERP  **Sprint:** 2  **Role:** QA / Tester  **Tester:** `<name>`  **Build/Date:** `<build>` / `<date>`
**Design reference:** S2 M1, S2 M3, S2 M4, S2 M5 (Confirm delete, Delete blocked)
**Rule under test:** Nothing is physically deleted. Users see active rows only. Admins see all rows, with deleted ones shaded.

| ID | Test case | Steps | Expected result | Role | Result | Notes |
|----|-----------|-------|-----------------|------|--------|-------|
| DEL-01 | Delete confirmation (customer) | Select Delete on C-002. | Dialog "Delete customer?" with Cancel and Delete. Text says it will be hidden from Users and an Admin can restore it. | Admin | ☐ | |
| DEL-02 | Cancel delete | Select Cancel. | Dialog closes. Row unchanged. | Admin | ☐ | |
| DEL-03 | Confirm delete | Select Delete. | Row becomes Inactive, shaded, Stamp DELETED with user and time. Actions show Restore only. | Admin | ☐ | |
| DEL-04 | Hidden from User | Log in as User. Open Customers. | The deleted customer is not listed. | User | ☐ | |
| DEL-05 | Database check | Check the table directly. | Record still exists. Only Status and Stamp changed. | Admin | ☐ | |
| DEL-06 | Restore | Select Restore on the deleted row. | Row returns to Active, not shaded, Stamp updated. Visible to Users again. | Admin | ☐ | |
| DEL-07 | Tab counts after delete | Delete one row. Check tabs. | Active decreases by 1. Inactive increases by 1. All unchanged. | Admin | ☐ | |
| DEL-08 | Delete blocked by active sales | Delete C-001 (Acme) while it has active sales. | "Action blocked" dialog: "Customer cannot be deleted. Acme Corporation has active sales. Delete or restore those sales first." Row stays Active. | Admin | ☐ | |
| DEL-09 | Delete allowed after children removed | Delete the active sales of the customer, then delete the customer. | Customer is deleted successfully. | Admin | ☐ | |
| DEL-10 | Delete product (soft) | Delete P-005. | Row Inactive, DELETED stamp, Restore button. Hidden from Users. | Admin | ☐ | |
| DEL-11 | Product with active sale lines | Delete a product used in an active sale line. | Blocked with a clear message (or per requirement). Record actual result. | Admin | ☐ | |
| DEL-12 | Restore product | Restore P-004. | Active again. Prices intact. | Admin | ☐ | |
| DEL-13 | Delete price row | Delete a price in Price history. | Same soft delete behavior as other rows. | Admin | ☐ | |
| DEL-14 | Deleted rows not selectable | Open Add sale. Open the Customer and Product drop-downs. | Deleted customers and products are not offered. | Admin | ☐ | |
| DEL-15 | Esc on dialogs | Open the delete dialog and the blocked dialog. Press Esc. | Both close. | Admin | ☐ | |
| DEL-16 | Server refuses direct delete | As a user without Delete rights, send the delete request directly. | Server refuses. Row unchanged. | User | ☐ | |

**Summary:** Passed ___ / Failed ___ / Blocked ___  **Bugs raised:** `<IDs>`
