# Sprint 2 – Sprint 1 Regression Test

**Project:** Hope, Inc. ERP  **Sprint:** 2 (regression of Sprint 1)  **Role:** QA / Tester  **Tester:** `<name>`  **Build/Date:** `<build>` / `<date>`
**Design reference:** Sprint 1 design: W1 to W7, S1 UM1 to UM5

| ID | Area | Test case | Expected result | Result | Notes |
|----|------|-----------|-----------------|--------|-------|
| REG1-01 | Log in | Log in with a valid username. | Main page opens. | ☐ | |
| REG1-02 | Log in | Log in with a valid email. | Main page opens. | ☐ | |
| REG1-03 | Log in | Wrong password. | Clear error. No login. | ☐ | |
| REG1-04 | Log in | Show / hide password toggle. | Password shows and hides. | ☐ | |
| REG1-05 | Log in | Pending account tries to log in. | Refused with a message that approval is needed. | ☐ | |
| REG1-06 | Log in | Blocked account tries to log in. | Refused. | ☐ | |
| REG1-07 | Register | Valid details. | Account created as Pending. Notice shown. | ☐ | |
| REG1-08 | Register | Username not 3 to 20 letters, numbers or underscores. | Error under the field. | ☐ | |
| REG1-09 | Register | Password under 8 characters, or without a letter or number. | Error under the field. | ☐ | |
| REG1-10 | Register | Confirm password does not match. | Error under the field. | ☐ | |
| REG1-11 | Register | Duplicate username or email. | Rejected with a clear error. | ☐ | |
| REG1-12 | Forgot password | Request a link for an existing email. | "Check your email" shown. | ☐ | |
| REG1-13 | Forgot password | Request a link for an unknown email. | Same "Check your email" message (no account disclosure). | ☐ | |
| REG1-14 | Reset password | Use a valid link and a valid new password. | Password changed. Can log in with it. | ☐ | |
| REG1-15 | Reset password | Open an expired link. | "This link no longer works" with Request a new link. | ☐ | |
| REG1-16 | Reset password | Reuse a link already used. | "This link no longer works". | ☐ | |
| REG1-17 | Main page | Menu and tiles follow rights. | Only permitted modules are shown. | ☐ | |
| REG1-18 | Main page | Role badge and Log out. | Correct role shown. Log out ends the session. | ☐ | |
| REG1-19 | User Management | Superadmin view lists all users with tabs. | All / Active / Pending / Blocked counts correct. | ☐ | |
| REG1-20 | User Management | Admin view. | Superadmin accounts hidden. Admin rows have no actions. | ☐ | |
| REG1-21 | User Management | Add user. | One-time password link is sent. Only a Superadmin can set the Admin role. | ☐ | |
| REG1-22 | User Management | Approve a Pending account. | Confirmation dialog, then the account is Active as User. | ☐ | |
| REG1-23 | User Management | Block and Unblock. | Confirmation dialog. Status and button change. Blocked user cannot log in. | ☐ | |
| REG1-24 | Rights dialog | Open Rights for a User. | 36 rights in 5 groups with the correct count ("n of 36"). | ☐ | |
| REG1-25 | Rights dialog | Save rights. | "Rights saved" message. Applies on next page. Audit log entry. | ☐ | |
| REG1-26 | Guard | Block the last active Superadmin. | Block is disabled, or "Cannot disable the last Superadmin" is shown. | ☐ | |
| REG1-27 | Accessibility | Keyboard focus and Esc. | Focus always visible. Dialogs close with Esc. | ☐ | |

**Summary:** Passed ___ / Failed ___ / Blocked ___  **New regressions:** `<bug IDs>`
