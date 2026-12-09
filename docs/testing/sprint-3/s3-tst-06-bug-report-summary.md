# S3-TST-06: Bug Report Summary and Fix Verification

**Sprint:** 3
**Tester:** Fiona Joy M. Amil
**Date:** November 20, 2026
**Build tested:** `main` at commit [short hash]
**Accounts used:** Superadmin fionajoyamil0110@gmail.com, Admin and User fionajoy0110@gmail.com

## Totals
| Item | Count |
|---|---|
| Test cases planned (S3-TST-01 to S3-TST-05) | 68 |
| Test cases run | 66 |
| Not run | 2 (TC-S3-EMP-14 and TC-S3-EMP-15) |
| Passed on the first run | 60 |
| Failed on the first run | 5 |
| Blocked on the first run | 1 (TC-S3-DEPT-03) |
| Passed after fixes and retest | 66 |
| Bugs logged | 5 |
| Fixed and verified | 5 |
| Still open | 0 |

## Bug List
| Bug | Title | Severity | Found in | Fixed by (PR) | Retest result | Status |
|---|---|---|---|---|---|---|
| #[bug1] | Department code cannot be entered when adding a department | Medium | TC-S3-DEPT-02, TC-S3-DEPT-03 | #[n] | Pass on [date] | Closed |
| #[bug2] | Employee list does not show current job and department | Medium | TC-S3-EMP-01 | #[n] | Pass on [date] | Closed |
| #[bug3] | No department filter on the employee list | Medium | TC-S3-EMP-04 | #[n] | Pass on [date] | Closed |
| #[bug4] | Employee with job history can be deleted without being blocked | High | TC-S3-EMP-13 | #[n] | Pass on [date] | Closed |
| #[bug5] | Only job history entry can be deleted without being blocked | Medium | TC-S3-HIST-13 | #[n] | Pass on [date] | Closed |

## Outstanding Defects
| Item | Impact | Plan |
|---|---|---|
| TC-S3-EMP-14 and TC-S3-EMP-15 (link an app user to an employee) were not run because the tester could not find where to link a user to an employee | The link between user accounts and employees (S3-DBA-03) is untested | Confirm with the Developer and DB Admin where the link is made, then run both cases. [Update this row with the result, or carry the cases to Sprint 4.] |

No bugs are open.

## Notes for the Sprint Review
- Most defects were in the employee screens (list display, filter and delete rules), plus the department code field. All were reported to the Developer and fixed.
- Delete rules for records with related data (employee with job history, last job history entry) should be rechecked in the Sprint 4 regression.
- The user-to-employee link still needs to be tested.
