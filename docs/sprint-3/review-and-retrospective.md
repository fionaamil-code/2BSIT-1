# Sprint 3 Review and Retrospective

## 1. Sprint goal
Deliver the Human Resources module of the HOPE ERP: departments and jobs, employees (list, create/edit, soft delete and separation date), job history, the employee profile with a job timeline, and salary visibility controlled by the View Job History right.

## 2. Sprint review

### Results
| Status | Count |
|---|---|
| Merged (new Sprint 3 tasks) | 29 / 30 (30 / 30 when this PR is merged) |
| Sprint 2 carryover merged (the six Sprint 2 Tester tasks) | 6 / 6 |
| Total including carryover | 35 / 36 (36 / 36 when this PR is merged) |

### Results by role
| Role | Member | Merged / total |
|---|---|---|
| Scrum Master | Fiona Joy M. Amil | 4/5 (5/5 with this PR) |
| UI/UX Designer | Dorothy Faith P. Cosa | 5/5 |
| DB Admin | Bervelyn Kim M. Dollesin | 6/6 |
| Developer | Xyd Roddney M. Caberto | 8/8 |
| Tester | Fiona Joy M. Amil | 6/6 |

### Task-by-task status
| Task ID | Task | Owner | Due day | Status | PR |
|---|---|---|---|---|---|
| S3-SM-01 | Sprint 3 planning notes and board | Amil | 1 | Merged | [#] |
| S3-DBA-01 | Views/queries: employee current job and department | Dollesin | 2 | Merged | [#] |
| S3-DEV-01 | Department list and CRUD | Caberto | 2 | Merged | [#] |
| S3-UIX-01 | Wireframes: department and job screens | Cosa | 2 | Merged | [#] |
| S3-DEV-02 | Job list and CRUD | Caberto | 3 | Merged | [#] |
| S3-SM-02 | Re-prioritize any Sprint 2 carryover | Amil | 3 | Merged | [#] |
| S3-TST-01 | Test cases: department and job | Amil | 3 | Merged | [#] |
| S3-UIX-02 | Wireframes: employee and profile screens | Cosa | 3 | Merged | [#] |
| S3-DBA-02 | Job history validation (no duplicate effective dates) | Dollesin | 4 | Merged | [#] |
| S3-DEV-03 | Employee list with search and filter | Caberto | 4 | Merged | [#] |
| S3-UIX-03 | Job timeline component design | Cosa | 4 | Merged | [#] |
| S3-DBA-03 | Link app_user.empno to employee | Dollesin | 5 | Merged | [#] |
| S3-DEV-04 | Employee create and edit form | Caberto | 5 | Merged | [#] |
| S3-SM-03 | Mid-sprint check and impediment log | Amil | 5 | Merged | [#] |
| S3-TST-02 | Test cases: employee | Amil | 5 | Merged | [#] |
| S3-UIX-04 | Hi-fi mockups and handoff notes | Cosa | 5 | Merged | [#] |
| S3-DBA-04 | Verify child-record delete checks for employee, department, job | Dollesin | 6 | Merged | [#] |
| S3-DEV-05 | Employee soft delete/restore and separation date | Caberto | 6 | Merged | [#] |
| S3-DBA-05 | HR demo data | Dollesin | 7 | Merged | [#] |
| S3-DEV-06 | Job history: add, edit and delete promotion or transfer | Caberto | 7 | Merged | [#] |
| S3-TST-03 | Job history tests (effective date, salary) | Amil | 7 | Merged | [#] |
| S3-DEV-07 | Employee profile with job timeline | Caberto | 8 | Merged | [#] |
| S3-SM-04 | Update velocity and Sprint 4 risk register | Amil | 8 | Merged | [#] |
| S3-TST-04 | Salary visibility and HR per-right permission tests | Amil | 8 | Merged | [#] |
| S3-DBA-06 | Indexes and backup/restore script | Dollesin | 9 | Merged | [#] |
| S3-DEV-08 | Restrict job history and salary visibility with the View Job History right | Caberto | 9 | Merged | [#] |
| S3-TST-05 | Regression test of Sprints 1-2 | Amil | 9 | Merged | [#] |
| S3-TST-06 | Bug reports and fix verification | Amil | 9 | Merged | [#] |
| S3-UIX-05 | Usability review of built screens | Cosa | 9 | Merged | [#] |
| S3-SM-05 | Sprint 3 review and retrospective report | Amil | 10 | In progress | This PR |

Status values: Merged, In review, In progress, Not started.

### Completed deliverables
- **Scrum Master:** Sprint 3 planning notes and board, carryover prioritization, mid-sprint check and impediment log, velocity update and Sprint 4 risk register.
- **UI/UX Designer:** department and job wireframes, employee and profile wireframes, job timeline component design, hi-fi mockups with handoff notes, and the usability review of the built screens.
- **Developer:** department and job CRUD, employee list with search and filter, employee create and edit form, employee soft delete, restore and separation date, job history add, edit and delete, employee profile with job timeline, and salary and job history visibility by the View Job History right.
- **DB Admin:** employee current job and department views, job history validation (no duplicate effective dates), the link between `app_user` and employee, delete checks for employee, department and job, HR demo data, and indexes with the backup and restore script.
- **Tester:** test cases and results for departments and jobs, employees, job history, salary visibility and HR permissions, the regression test of Sprints 1 and 2, and the bug report summary with fix verification.

### Carried over to Sprint 4
No tasks are carried over to Sprint 4 from the planned Sprint 3 work. The Sprint 2 Tester tasks that were carried into Sprint 3 are merged.

Open testing item: TC-S3-EMP-14 and TC-S3-EMP-15 (linking an app user to an employee) were not run because the tester could not find where the link is made. They are listed in the bug summary as outstanding. [Update this line once the link is tested, or carry the two cases into the Sprint 4 regression.]

### Testing Summary
- Test cases planned: 68; run: 66; not run: 2 (TC-S3-EMP-14 and TC-S3-EMP-15)
- First run: 60 passed, 5 failed, 1 blocked
- After the Developer's fixes and retest: 66 passed, 0 failed
- Bugs found: 5; fixed and verified: 5; open: 0
- Bugs: department code could not be entered; employee list did not show the current job and department; no department filter on the employee list; an employee with job history could be deleted without being blocked; the only job history entry could be deleted without being blocked.
- Full details: `docs/testing/sprint-3/s3-tst-06-bug-report-summary.md`

### Impediments
Summary of the impediment log (`docs/sprint-3/impediment-log.md`):
- [Copy the impediments from your log, with how each was resolved. If the log recorded none, write: "No impediments were reported in Sprint 3."]
- **Defects found in testing.** Five defects were found in the employee, department and job history screens. They were reported to the Developer and fixed after they were reported, and all were retested.

## 3. Retrospective
Held on [date] with [all members]. Everyone answered the same three questions. The points below come from the sprint results and need the team's confirmation.

### What went well
- Developer completed 8 of 8 tasks, DB Admin 6 of 6, UI/UX Designer 5 of 5 and Tester 6 of 6.
- The six Sprint 2 testing tasks that were carried over were cleared, so Sprint 4 starts with no carryover.
- Testing was done by a different member from the Developer, so features were checked independently. This was an action from the Sprint 2 retrospective.
- The Developer fixed every reported defect quickly, and all fixes were retested.
- All DB Admin tasks were merged, so the database work did not block the developer as it did in Sprint 1.

### What did not go well
- Delete rules were missed in two places (an employee with job history and the only job history entry), and the department code and employee list problems reached testing. These should have been caught earlier.
- Two test cases could not be run because it was not clear where an app user is linked to an employee.
- The Developer still held a large share of the work (8 development tasks and the fixes after testing).
- [Add one problem the team raised.]

### Improvements for Sprint 4
| Action | Owner | Due | How we will know it worked |
|---|---|---|---|
| Check delete and validation rules in each new screen before opening the PR | Caberto | Every Sprint 4 PR | Fewer delete and validation defects reported by the tester |
| Test each feature right after it is merged | Amil | Every Sprint 4 feature | Each S4-TST task merged within a day of its feature |
| Document where the app user is linked to an employee and run TC-S3-EMP-14 and 15 | Dollesin / Amil | Sprint 4 Day [n] | Both cases are run and recorded |
| Do the release checklist and demo script early | Amil | Sprint 4 Day 8 | S4-SM-03 merged by Day 8 |
| One task per PR, checked at review | All | Every PR | Files changed shows only that task |

## 4. Sprint 4 outlook
- **Scope:** Sales, payments and balances, the seven reports, the audit log viewer, final testing and the release.
- **Carryover:** none, apart from the two untested link cases listed above.
- **Risks:** see [`docs/sprint-3/sprint-4-risk-register.md`](https://github.com/fionaamil-code/2BSIT-1/blob/main/docs/sprint-3/sprint-4-risk-register.md). The top risks are testing capacity, the complexity of sales and payments, and having no later sprint to absorb problems.

## 5. Links
- Board: [Sprint 3 board]([link])
- Merged PRs: https://github.com/fionaamil-code/2BSIT-1/pulls?q=is%3Apr+is%3Amerged
- Planning notes: [`docs/sprint-3/planning-notes.md`](https://github.com/fionaamil-code/2BSIT-1/blob/main/docs/sprint-3/planning-notes.md)
- Carryover prioritization: [`docs/sprint-3/carryover-prioritization.md`](https://github.com/fionaamil-code/2BSIT-1/blob/main/docs/sprint-3/carryover-prioritization.md)
- Mid-sprint check: [`docs/sprint-3/mid-sprint-check.md`](https://github.com/fionaamil-code/2BSIT-1/blob/main/docs/sprint-3/mid-sprint-check.md)
- Impediment log: [`docs/sprint-3/impediment-log.md`](https://github.com/fionaamil-code/2BSIT-1/blob/main/docs/sprint-3/impediment-log.md)
- Velocity and burndown: [`docs/sprint-3/velocity-and-burndown.md`](https://github.com/fionaamil-code/2BSIT-1/blob/main/docs/sprint-3/velocity-and-burndown.md)
- Bug report summary: [`docs/testing/sprint-3/s3-tst-06-bug-report-summary.md`](https://github.com/fionaamil-code/2BSIT-1/blob/main/docs/testing/sprint-3/s3-tst-06-bug-report-summary.md)
