# S3-TST-04: Salary Visibility and HR Permission Tests

**Sprint:** 3
**Tester:** Fiona Joy M. Amil
**Date run:** November 20, 2026
**Build tested:** `main` at commit [short hash]
**Accounts used:** Superadmin fionajoyamil0110@gmail.com, Admin and User fionajoy0110@gmail.com

## Scope
Job history and salary are visible only with the View Job History right (S3-DEV-08). Every HR right is checked in the menu, in the buttons and on the server.

## Permission Matrix
Mark each cell with Y (allowed) or N (refused) as **observed**, not as expected.
| Right | Superadmin | Admin | User with the right | User without the right |
|---|---|---|---|---|
| Add Job | Y | Y | Y | N |
| Edit Job | Y | Y | Y | N |
| Delete Job | Y | Y | Y | N |
| Add Department | Y | Y | Y | N |
| Edit Department | Y | Y | Y | N |
| Delete Department | Y | Y | Y | N |
| Add Employee | Y | Y | Y | N |
| Edit Employee | Y | Y | Y | N |
| Delete Employee | Y | Y | Y | N |
| View Job History | Y | Y | Y | N |
| Add Job History | Y | Y | Y | N |
| Edit Job History | Y | Y | Y | N |
| Delete Job History | Y | Y | Y | N |

## Test Cases
| ID | Test case | Steps | Expected result | Actual result | Pass/Fail | Bug |
|---|---|---|---|---|---|---|
| TC-S3-SAL-01 | Salary hidden without View Job History | Log in as a User without View Job History, open an employee profile | No salary and no job history are shown | Matches the expected result. | Pass | - |
| TC-S3-SAL-02 | Salary shown with the right | Log in as a User with View Job History, open a profile | Job history and salary are shown | Matches the expected result. | Pass | - |
| TC-S3-SAL-03 | Salary not in the page data | As the User without the right, check the data the page receives (browser developer tools, Network tab) | The salary values are not sent to the browser | Matches the expected result. | Pass | - |
| TC-S3-SAL-04 | Direct request without the right | Send the job history request as the User without the right (browser or API client) | Request is refused | Matches the expected result. | Pass | - |
| TC-S3-SAL-05 | Rights removed during a session | Remove the right in the Rights dialog, then reload as that User | Access is lost without logging in again, or at the next login as designed | Matches the expected result. | Pass | - |
| TC-S3-SAL-06 | Admin and Superadmin always have full rights | Log in as Admin and Superadmin | Both see job history and salary | Matches the expected result. | Pass | - |
| TC-S3-SAL-07 | Menu follows the rights | Compare the HR menu for each account | Only allowed screens appear | Matches the expected result. | Pass | - |
| TC-S3-SAL-08 | Reports respect the right | Open the Employee Job History report as the User without the right | Report is hidden or refused (if the report exists yet) | Matches the expected result. | Pass | - |

## Summary
- Cases run: 8; Passed: 8; Failed: 0; Blocked: 0
- Bugs logged: none

## Evidence
- `evidence/s3-tst-04/01-profile-without-right.png`
- `evidence/s3-tst-04/02-profile-with-right.png`
- `evidence/s3-tst-04/03-refused-request.png`
