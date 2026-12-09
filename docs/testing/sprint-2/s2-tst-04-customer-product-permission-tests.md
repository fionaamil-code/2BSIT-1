# Sprint 2 – Per-Right Permission Tests (Customer and Product)

**Project:** Hope, Inc. ERP  **Sprint:** 2  **Role:** QA / Tester  **Tester:** `<name>`  **Build/Date:** `<build>` / `<date>`
**Design reference:** S1 UM4 Rights dialog, S2 M1 to M4
**Rule under test:** Hiding a button is a courtesy. The server must also refuse the action.

**Method:** Use a test user with exactly one right ticked at a time. For each row, check the UI and then try the action directly against the server (for example with the API or a saved request).

| ID | Right | With right OFF: UI | With right OFF: server | With right ON | UI result | Server result | ON result |
|----|-------|--------------------|------------------------|---------------|-----------|---------------|-----------|
| PER-01 | Add Customer | Add customer button hidden | Create refused | Customer can be added | ☐ | ☐ | ☐ |
| PER-02 | Edit Customer | Edit button hidden | Update refused | Customer can be edited | ☐ | ☐ | ☐ |
| PER-03 | Delete Customer | Delete button hidden | Delete refused | Customer can be deleted | ☐ | ☐ | ☐ |
| PER-04 | Add Product | Add product button hidden | Create refused | Product can be added | ☐ | ☐ | ☐ |
| PER-05 | Edit Product | Edit button hidden | Update refused | Product can be edited | ☐ | ☐ | ☐ |
| PER-06 | Delete Product | Delete button hidden | Delete refused | Product can be deleted | ☐ | ☐ | ☐ |
| PER-07 | Add Price | Add price button hidden | Create refused | Price can be added | ☐ | ☐ | ☐ |
| PER-08 | Edit Price | Price Edit button hidden | Update refused | Price can be edited | ☐ | ☐ | ☐ |
| PER-09 | Delete Price | Price Delete button hidden | Delete refused | Price can be deleted | ☐ | ☐ | ☐ |

## Other permission cases

| ID | Test case | Steps | Expected result | Result | Notes |
|----|-----------|-------|-----------------|--------|-------|
| PER-10 | No rights in a module | Give a User no Customer rights. Log in. | Customers menu item and dashboard tile are not shown. | ☐ | |
| PER-11 | Direct URL without rights | Open the Customers URL directly. | Access refused or redirected. No data shown. | ☐ | |
| PER-12 | All / None buttons | In the Rights dialog, select All then None for Customer Management. | All customer rights tick, then untick. | ☐ | |
| PER-13 | Rights apply next page | Change a right for a logged-in user. | New right applies the next time the user opens a page. Audit log records the change. | ☐ | |
| PER-14 | Admin vs User view | Compare Admin and User on the same list. | Admin sees Status, Stamp, Inactive rows, Restore. User does not. | ☐ | |
| PER-15 | Restore right | Check who can see and use Restore. | Only Admin sees Restore. Server refuses a User's restore request. | ☐ | |
| PER-16 | Blocked user | Block a user with rights, then try to log in. | Login refused. Existing session cannot act. | ☐ | |

**Summary:** Passed ___ / Failed ___ / Blocked ___  **Bugs raised:** `<IDs>`
