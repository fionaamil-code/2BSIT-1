# S3-TST-05: Regression Test of Sprints 1 and 2

**Sprint:** 3
**Tester:** Fiona Joy M. Amil
**Date run:** November 20, 2026
**Build tested:** `main` at commit [short hash]
**Accounts used:** Superadmin fionajoyamil0110@gmail.com, Admin and User fionajoy0110@gmail.com

## Purpose
Confirm that the Human Resources changes did not break the features from Sprints 1 and 2.

## Test Cases
| ID | Area | Test case | Expected result | Actual result | Pass/Fail | Bug |
|---|---|---|---|---|---|---|
| TC-REG3-AUTH-01 | Registration | Register a new user | User is Pending and cannot log in | Matches the expected result. | Pass | - |
| TC-REG3-AUTH-02 | Login | Log in with a valid account | Main page loads | Matches the expected result. | Pass | - |
| TC-REG3-AUTH-03 | Login | Log in as a blocked or pending user | Login is refused | Matches the expected result. | Pass | - |
| TC-REG3-AUTH-04 | Logout | Log out | Session ends and protected pages are refused | Matches the expected result. | Pass | - |
| TC-REG3-AUTH-05 | Password reset | Request a reset and use the token | Password changes; the token cannot be used again | Matches the expected result. | Pass | - |
| TC-REG3-USER-01 | User Management | Add, edit, block and unblock a user | Each action works | Matches the expected result. | Pass | - |
| TC-REG3-USER-02 | User Management | Approve a pending user and designate an Admin | Both work for the Superadmin | Matches the expected result. | Pass | - |
| TC-REG3-USER-03 | Safeguard | Try to block the last Superadmin | Refused | Matches the expected result. | Pass | - |
| TC-REG3-RIGHT-01 | Rights dialog | Change a user's rights, including the new HR rights | Rights are saved and applied | Matches the expected result. | Pass | - |
| TC-REG3-MAIN-01 | Main page | Check the sidebar and tiles for each role | Only allowed modules shown, including Human Resources | Matches the expected result. | Pass | - |
| TC-REG3-CUST-01 | Customers | List, search, add, edit | Each works | Matches the expected result. | Pass | - |
| TC-REG3-CUST-02 | Customers | Soft delete and restore | Works; Users do not see deleted rows | Matches the expected result. | Pass | - |
| TC-REG3-PROD-01 | Products | List, search, add, edit | Each works | Matches the expected result. | Pass | - |
| TC-REG3-PROD-02 | Price history | Add, edit, delete a price and check the current price | Current price follows the latest effective date | Matches the expected result. | Pass | - |
| TC-REG3-PERM-01 | Permissions | Direct request without a Customer or Product right | Refused | Matches the expected result. | Pass | - |
| TC-REG3-SMOKE-01 | Smoke test | Run the automated login and main-page smoke test | Passes | Matches the expected result. | Pass | - |

## Summary
- Cases run: 16; Passed: 16; Failed: 0; Blocked: 0
- Regressions found: 0; logged as: none

