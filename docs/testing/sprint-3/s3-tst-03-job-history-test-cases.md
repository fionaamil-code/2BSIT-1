# S3-TST-03: Job History Test Cases (Effective Date and Salary)

**Sprint:** 3
**Tester:** Fiona Joy M. Amil
**Date run:** November 20, 2026
**Build tested:** `main` at commit [short hash]
**Accounts used:** Superadmin fionajoyamil0110@gmail.com, Admin and User fionajoy0110@gmail.com

## Scope
Add, edit and delete a promotion or transfer (S3-DEV-06), no duplicate effective dates (S3-DBA-02), and the job timeline on the employee profile (S3-DEV-07).

## Test Cases
| ID | Test case | Steps | Expected result | Actual result | Pass/Fail | Bug |
|---|---|---|---|---|---|---|
| TC-S3-HIST-01 | View job history | Open an employee profile | Job timeline shows entries from oldest to newest, with job, department, salary and effective date | Matches the expected result. | Pass | - |
| TC-S3-HIST-02 | Add a promotion | Add a new job history entry with a later effective date, a new job and a higher salary | Entry is saved and appears on the timeline | Matches the expected result. | Pass | - |
| TC-S3-HIST-03 | Add a transfer | Add an entry with a new department and the same job | Entry is saved and the current department changes | Matches the expected result. | Pass | - |
| TC-S3-HIST-04 | Current job and department | After adding an entry, check the employee list | List shows the job and department of the latest effective date | Matches the expected result. | Pass | - |
| TC-S3-HIST-05 | Duplicate effective date | Add an entry with an effective date that the employee already has | Save is refused with a clear message | Matches the expected result. | Pass | - |
| TC-S3-HIST-06 | Effective date before the hire date | Add an entry dated before the hire date | Save is refused | Matches the expected result. | Pass | - |
| TC-S3-HIST-07 | Salary of zero or negative | Enter 0 and then -100 | Save is refused | Matches the expected result. | Pass | - |
| TC-S3-HIST-08 | Salary with letters | Enter text in the salary field | Save is refused | Matches the expected result. | Pass | - |
| TC-S3-HIST-09 | Required fields empty | Save with the job or effective date empty | Validation messages shown | Matches the expected result. | Pass | - |
| TC-S3-HIST-10 | Edit an entry | Change the salary of an existing entry | Change appears on the timeline | Matches the expected result. | Pass | - |
| TC-S3-HIST-11 | Edit to a duplicate date | Edit an entry so its effective date equals another entry's date | Save is refused | Matches the expected result. | Pass | - |
| TC-S3-HIST-12 | Delete an entry | Delete the latest entry | Entry is removed and the current job returns to the previous entry | Matches the expected result. | Pass | - |
| TC-S3-HIST-13 | Delete the only entry | Delete the only entry of an employee | Blocked, or handled as designed | First run: the only job history entry of an employee was deleted and the delete was not blocked. Retest after the fix on [date]: the delete is blocked with a message. | Fail, then Pass after fix | #[bug5] |
| TC-S3-HIST-14 | Employee Job History report data | Compare the timeline with the data in the database | Same entries and order | Matches the expected result. | Pass | - |

## Summary
- Cases run: 14
- First run: 13 passed, 1 failed (TC-S3-HIST-13)
- After the Developer's fix and retest: 14 passed, 0 failed
- Bugs logged: #[bug5] (fixed and verified)
