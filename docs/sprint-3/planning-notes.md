# Sprint 3 Planning Notes

**Sprint:** 3 (Weeks 5-6)  
**Date:** November 17, 2026  
**Prepared by:** Fiona Joy M. Amil (Scrum Master)

## Sprint Goal
Deliver the Human Resources module of the HOPE ERP: departments and jobs, employees (list, create/edit, soft delete and separation date), job history with promotions and transfers, the employee profile with a job timeline, and salary visibility controlled by the View Job History right. The employee record is linked to the user account (`app_user.empno`).

## Scope (30 new tasks + carryover)
| Role | Member | Tasks | What they deliver |
|---|---|---|---|
| Scrum Master | Fiona Joy M. Amil | 5 | Planning, carryover re-prioritization, mid-sprint check, velocity and Sprint 4 risk register, review and retrospective |
| UI/UX Designer | Dorothy Faith P. Cosa | 5 | Department/job, employee and profile wireframes, job timeline component, hi-fi mockups, usability review |
| DB Admin | Bervelyn Kim M. Dollesin | 6 | Employee current job/department views, job history validation, app_user–employee link, delete checks, HR demo data, indexes and backup/restore |
| Developer | Xyd Roddney M. Caberto | 8 | Department and job CRUD, employee list, create/edit, soft delete and separation date, job history, profile with timeline, salary visibility |
| Tester | Amil, Cosa | 6 | Department/job, employee and job history tests, salary visibility and per-right tests, regression of Sprints 1-2, bug reports |

## Carryover from Sprint 2
| Task ID | Task | Owner | Status at planning |
|---|---|---|---|
| S2-TST-01 | Test the customer module | Cosa | Merged |
| S2-TST-02 | Test products and price history | Cosa | Merged |
| S2-TST-03 | Test soft delete, restore and blocked delete | Cosa | Merged |
| S2-TST-04 | Per-right permission tests for customer and product | Cosa | Merged |
| S2-TST-05 | Regression test of Sprint 1 | Cosa | Merged |
| S2-TST-06 | Report bugs and verify fixes | Cosa | Merged |

Priorities for each carried-over task are set in S3-SM-02.

## Order of Work
1. Finish the Sprint 2 testing carryover first.
2. Lookup tables: departments and jobs (S3-UIX-01, S3-DEV-01, S3-DEV-02, S3-TST-01).
3. Employees: views, list, create/edit, soft delete (S3-DBA-01, S3-DEV-03 to S3-DEV-05, S3-TST-02).
4. Job history and profile: validation, history, timeline (S3-DBA-02, S3-DEV-06, S3-DEV-07, S3-UIX-03).
5. Salary visibility, regression and sign-off (S3-DEV-08, S3-TST-04 to S3-TST-06).

## Dependencies
- S3-DEV-03 to S3-DEV-05 need S3-DBA-01 and the department and job tables.
- S3-DEV-06 needs S3-DBA-02 (no duplicate effective dates).
- S3-DEV-08 needs the View Job History right from Sprint 1.
- S3-DBA-03 (app_user–employee link) needs the employee table and the Sprint 1 user tables.
- Every S3-TST task needs its feature merged first.

## Risks
| Risk | Mitigation | Owner |
|---|---|---|
| Testing carryover and Sprint 3 tests all sit with one person (14 of 30 tasks are Developer/Tester) | Test each feature right after it is merged; share testing with another member | Amil / Caberto |
| HR depends on database work finished late in earlier sprints | DB tasks merged by their due day; check at the mid-sprint check | Dollesin |
| Salary and job history are sensitive data | Rights enforced on the server, not only in the UI; permission tests (S3-TST-04) | Caberto |

## Agreements for this sprint
- One task per PR, linked with `Closes #n`.
- A teammate who is not the author approves every PR.
- Bugs are logged as `bug` issues with the `sprint-3` label.
- Board is updated the same day a task changes status.

