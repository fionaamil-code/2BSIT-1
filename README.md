# HOPE, Inc. ERP

A web-based ERP system for HOPE, Inc. that manages customers, products and price history, human resources, sales, payments and reports, with user accounts, approval, blocking and per-action rights.

**Group:** Mga Bai
**Course:** 2BSIT - 1
**Repository:** https://github.com/fionaamil-code/2BSIT-1

## Team
| Member | Role | Responsibilities |
|---|---|---|
| Fiona Joy M. Amil | Scrum Master | Repository workflow, sprint planning, tracking, reviews and retrospectives, testing support |
| Dorothy Faith P. Cosa | UI/UX Designer | Design system, wireframes, mockups, usability reviews |
| Bervelyn Kim M. Dollesin | DB Admin | Database schema, migrations, queries and views, constraints, backup and restore |
| Xyd Roddney M. Caberto | Developer and Tester | Application features and testing |

## Modules
| Module | What it does | Sprint |
|---|---|---|
| Authentication and users | Registration (Pending until approved), login, logout, password reset, User Management, Rights dialog | 1 |
| Customers | List, search, create and edit, soft delete and restore | 2 |
| Products and price history | Product management, price history, current price as of a date | 2 |
| Human Resources | Departments, jobs, employees, job history, employee profile with job timeline, salary visibility by right | 3 |
| Sales | Sale header and line items, price as of the sales date, soft delete and restore | 4 |
| Payments and balances | Payments against transactions, balance per transaction and customer | 4 |
| Reports | Seven reports with filters, Top N, Print and Save as PDF | 4 |
| Audit log | Key actions are logged and viewable by the Superadmin | 1 and 4 |

## Roles and Rights
- **Superadmin:** manages every account, approves users, designates Admins. The last Superadmin cannot be blocked or removed.
- **Admin:** manages Users only and has full rights in every module.
- **User:** can use only the modules and actions granted through the Rights dialog.
- Rights are checked on the server, not only hidden in the screen.

## Technology
HTML, CSS and JavaScript for the front end; Supabase for the database and authentication; Cloudflare for hosting; GitHub for version control and the Scrum board.


## Repository Structure
| Path | Contents |
|---|---|
| `.github/` | Pull request template and issue templates |
| `docs/` | Roadmap, working agreement, Definition of Done, role guide, sprint documents, design, testing and devlog |
| `docs/sprint-1/` to `docs/sprint-4/` | Planning notes, mid-sprint checks, impediment logs, reviews and retrospectives |
| `docs/design/` | Sitemap, design system, wireframes and mockups |
| `docs/testing/` | Test plans, test cases, test results and bug summaries |
| `docs/devlog/` | Developer log 

## How We Work
- Scrum in four sprints of ten sprint days each, tracked on the GitHub Projects board.
- Every task is one issue and one pull request.
- A pull request must be linked to its issue with `Closes #n`, approved by a teammate who is not the author, and merged to `main`.
- Branches: `scrum-master`, `developer`, `ui-ux`, `tester` and `db-admin` (one per role), [confirm the names the team uses].
- `main` is protected: no direct commits.
- Bugs are tracked as issues with the `bug` label.

## Documentation
- [Roadmap](docs/roadmap.md)
- [Working agreement](docs/working-agreement.md)
- [Definition of Done](docs/definition-of-done.md)
- [Role guide](docs/role-guide.md)
- Sprint documents: [`docs/sprint-1`](docs/sprint-1), [`docs/sprint-2`](docs/sprint-2), [`docs/sprint-3`](docs/sprint-3), [`docs/sprint-4`](docs/sprint-4)
- [Testing](docs/testing)
- [Design](docs/design)

## Security Notes
- Passwords are stored as salted hashes.
- Password reset tokens expire and can be used once.
- Blocked and pending users cannot sign in.
- Salary and job history are visible only with the View Job History right.
- Deletes are soft deletes with a status and stamp.

## Project Status
| Sprint | Focus | Status |
|---|---|---|
| 1 | Database, authentication, User Management, Rights | Complete |
| 2 | Customers and Products | Complete |
| 3 | Human Resources | Complete |
| 4 | Sales, payments, reports, audit log and release | Complete |

