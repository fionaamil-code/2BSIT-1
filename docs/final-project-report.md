# HOPE, Inc. ERP: Final Project Report

**Team:** HOPE, Inc. ERP project team (2BSIT-1)
**Prepared by:** Fiona Joy M. Amil, Scrum Master
**Date:** December 2026
**Repository:** https://github.com/fionaamil-code/2BSIT-1

## 1. Project Summary
HOPE, Inc. ERP is a web-based system that manages customers, products and price history, human resources, sales, payments and reports, with user accounts, approval, blocking and per-action rights. It was built in four sprints using Scrum with pull requests as the unit of work.

## 2. Team and Roles
| Member | Role | Main responsibilities |
|---|---|---|
| Fiona Joy M. Amil | Scrum Master and Tester (Sprint 3) | Repository and workflow, planning, tracking, reviews and retrospectives; Sprint 3 testing |
| Dorothy Faith P. Cosa | UI/UX Designer | Design system, wireframes, mockups, usability reviews |
| Bervelyn Kim M. Dollesin | DB Admin | Schema, migrations, queries and views, constraints, backup and restore |
| Xyd Roddney M. Caberto | Developer | Application features and bug fixes |

## 3. Modules Delivered
| Module | What it does | Sprint |
|---|---|---|
| Authentication and users | Registration (Pending), approval, login, password reset, User Management, Rights dialog (36 rights) | 1 |
| Customers | List, search, create/edit, soft delete and restore | 2 |
| Products and price history | Product CRUD, price history, current price as of a date | 2 |
| Human Resources | Departments, jobs, employees, job history, profile and timeline, salary visibility | 3 |
| Sales | Sale header, line items, price as of the sales date, soft delete and restore | 4 |
| Payments and balances | Payments against transactions, balance per transaction and customer | 4 |
| Reports | Seven reports with filters, Top N, Print and Save as PDF | 4 |
| Audit log | Logged key actions and a Superadmin viewer | 1 and 4 |

## 4. Technology
Plain HTML, CSS and JavaScript for the front end; Supabase for the database (SQL scripts and migrations) and an Edge Function for creating users; Cloudflare for the deployment build; GitHub for version control, pull requests and the Projects board; VS Code for development.

## 5. How the Team Worked
- Scrum with four sprints of ten sprint days each, a GitHub Projects board, and one issue per task.
- Every change went through a pull request: linked to an issue, one task per PR, approved by a teammate, then merged to `main`.
- Each sprint had planning notes, a mid-sprint check, an impediment log, a review and a retrospective.
- Definition of Done and a working agreement were written in Sprint 1.

## 6. Sprint Results
| Sprint | Goal | Planned | Merged | Completion |
|---|---|---|---|---|
| 1 | Foundation: database, authentication, User Management, Rights | 30 | 25 | 83% |
| 2 | Customers and Products | 35 (30 + 5 carryover) | 29 | 83% |
| 3 | Human Resources | 36 (30 + 6 carryover) | 36 | 100% |
| 4 | Sales, payments, reports, audit log, release | 30 | 30 | 100% |
| **Total** | | 120 tasks | 120 | 100% |

Carryover tasks are counted in the sprint where they were finished, so all 120 tasks in the task sheet were merged by the end of Sprint 4.

## 7. Testing
- Test plan, test cases and regression tests were written for each sprint.
- Sprint 3: 68 test cases planned, 66 run; 60 passed on the first run, 5 failed, 1 blocked; all 66 passed after the Developer's fixes. 5 bugs found, 5 fixed and verified, 0 open.
- Sprint 1: 22 test cases run, 22 passed; 3 bugs found, 3 fixed and verified.
- Sprint 2 and Sprint 4: the figures are in the Sprint 2 and Sprint 4 review reports and the final test sign-off report.
- Sprint 4 included the end-to-end test, the full regression across all modules and the final sign-off.
- Defects found in every sprint were reported as `bug` issues, fixed by the Developer and retested.
- Final sign-off report: `docs/testing/sprint-4/s4-tst-06-final-signoff-report.md`

## 8. Security Features
- Passwords stored as salted hashes
- Expiring, single-use reset tokens
- Rights enforced on the server, not only in the UI
- The last Superadmin cannot be blocked or removed
- Soft delete with status and stamp; audit log of key actions
- Salary and job history visible only with the View Job History right

## 9. Challenges and How We Handled Them
| Challenge | What happened | What we did |
|---|---|---|
| Database work finished late in Sprint 1 | Five DB tasks carried over to Sprint 2 | Moved DB tasks first in each sprint and set Day 3 targets |
| One person held Developer and Tester work | 14 of 30 tasks in Sprints 1 and 2, and testing ran behind in Sprint 2 | In Sprint 3 testing was done by a different member, and the six Sprint 2 testing tasks that were carried over were cleared |
| Repository setup mistakes | Template folder had a trailing space, so GitHub ignored templates | Fixed in a follow-up PR; naming rules added to the working agreement |
| Defects found late in testing | In Sprint 3, testing found 5 defects (department code, employee list display, department filter, and two delete rules) | Reported as bug issues, fixed by the Developer and retested |

## 10. Lessons Learned
- Do the database work first in each sprint so the developer is not blocked.
- Write naming rules and folder structure down at the start, before the first PR.
- Separate building from testing: testing by a different member found problems the builder missed.
- Test each feature right after it is merged, not at the end of the sprint.
- Check delete and validation rules for related data while building, not only in testing.

## 11. Future Work
- Send reset links by email from the system.
- Add dashboards and more reports, such as sales by month.
- Run the automated tests on every pull request in continuous integration.
- Fix the deployment build and publish the system to a hosting service.
- Add a user interface for linking a user account to an employee, with clear instructions.

## 12. Documents and Evidence
- Roadmap: `docs/roadmap.md`
- Working agreement, Definition of Done, role guide: `docs/`
- Design: `docs/design/`
- Sprint folders: `docs/sprint-1/` to `docs/sprint-4/`
- Release checklist and demo script: `docs/sprint-4/`
- Developer devlog: `docs/devlog/`
