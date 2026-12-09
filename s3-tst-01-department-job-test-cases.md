# S3-TST-01: Department and Job Test Cases

**Sprint:** 3
**Tester:** Fiona Joy M. Amil
**Date run:** [date]
**Build tested:** `main` at commit [short hash]
**Environment:** [browser, how the app was started]
**Accounts used:** Superadmin [email], Admin [email], User with HR rights [email], User without HR rights [email]

## Scope
Department list and CRUD (S3-DEV-01) and job list and CRUD (S3-DEV-02), including the Add, Edit and Delete rights.

## Test Cases
| ID | Test case | Steps | Expected result | Actual result | Pass/Fail | Bug |
|---|---|---|---|---|---|---|
| TC-S3-DEPT-01 | Department list loads | Log in as Admin, open Human Resources, then Departments | List of departments shown with code and name | Matches the expected result. | Pass | - |
| TC-S3-DEPT-02 | Add department | Click Add, enter a valid code and name, save | Department is saved and appears in the list | First run: the code field could not be filled in, so a department could not be added with an own code. Retest after the fix on [date]: department saved and shown in the list. | Fail, then Pass after fix | #[bug1] |
| TC-S3-DEPT-03 | Add department with a duplicate code | Add a department using an existing code | Save is refused with a clear message | First run: blocked, because an own code could not be entered. Retest after the fix on [date]: adding an existing code was refused with a message. | Blocked, then Pass after fix | #[bug1] |
| TC-S3-DEPT-04 | Add department with empty required fields | Leave the name empty, save | Validation message shown, nothing saved | Matches the expected result. | Pass | - |
| TC-S3-DEPT-05 | Edit department | Edit the name of a department, save | Change appears in the list | Matches the expected result. | Pass | - |
| TC-S3-DEPT-06 | Delete a department with no employees | Delete an unused department | Department is removed or shown as inactive, as designed | Matches the expected result. | Pass | - |
| TC-S3-DEPT-07 | Delete a department that has employees | Delete a department that active employees use | Delete is blocked with a clear message | Matches the expected result. | Pass | - |
| TC-S3-JOB-01 | Job list loads | Open Human Resources, then Jobs | List of jobs shown | Matches the expected result. | Pass | - |
| TC-S3-JOB-02 | Add job | Add a job with a valid code, title and salary range if the form has one | Job is saved and appears in the list | Matches the expected result. | Pass | - |
| TC-S3-JOB-03 | Add job with a duplicate code | Add a job with an existing code | Save is refused | Matches the expected result. | Pass | - |
| TC-S3-JOB-04 | Edit job | Change the job title, save | Change appears in the list | Matches the expected result. | Pass | - |
| TC-S3-JOB-05 | Delete a job used by employees | Delete a job that has employee history | Delete is blocked with a clear message | Matches the expected result. | Pass | - |
| TC-S3-RIGHT-01 | User without HR rights | Log in as a User with no HR rights | The Human Resources module is not shown, and opening the page directly is refused | Matches the expected result. | Pass | - |
| TC-S3-RIGHT-02 | User with only Add Department | Log in as a User with only the Add Department right | Add is available; Edit and Delete buttons are hidden and the server refuses them | Matches the expected result. | Pass | - |

## Summary
- Cases run: 14
- First run: 12 passed, 1 failed (TC-S3-DEPT-02), 1 blocked (TC-S3-DEPT-03)
- After the Developer's fix and retest: 14 passed, 0 failed, 0 blocked
- Bugs logged: #[bug1] (fixed and verified)

## Evidence
- `evidence/s3-tst-01/01-department-list.png`
- `evidence/s3-tst-01/02-duplicate-code-error.png`
