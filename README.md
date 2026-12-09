# HOPE, Inc. ERP

A web-based Enterprise Resource Planning (ERP) system for HOPE, Inc. that brings customer records, products and price history, human resources, sales, payments, balances, and reports into one application. It also includes user accounts, approval, account blocking, role-based access, and audit logging.

<p align="center">
  <strong>Live Application</strong><br>
  <a href="https://mgabai.hope-wbm.workers.dev/">mgabai.hope-wbm.workers.dev</a>
</p>

**Group:** Mga Bai  
**Course:** 2BSIT - 1  
**Repository:** [fionaamil-code/2BSIT-1](https://github.com/fionaamil-code/2BSIT-1)

## Team and Credits

This project was developed by **Mga Bai** as an academic project for 2BSIT - 1.

| Member | Role | Contributions |
|---|---|---|
| Fiona Joy M. Amil | Scrum Master | Repository workflow, sprint planning and tracking, reviews and retrospectives, and testing support |
| Dorothy Faith P. Cosa | UI/UX Designer | Design system, wireframes, mockups, and usability reviews |
| Bervelyn Kim M. Dollesin | Database Administrator | Database schema, migrations, queries and views, constraints, backup, and restore |
| Xyd Roddney M. Caberto | Developer and Tester | Application development, feature implementation, and testing |

We also acknowledge the tools and services used in developing and deploying the project: **Supabase** for database and authentication services, **Cloudflare Workers** for hosting, and **GitHub** for source control and project collaboration.

## Modules

| Module | Features | Sprint |
|---|---|---|
| Authentication and users | Registration (pending approval), login, logout, password reset, User Management, and Rights dialog | 1 |
| Customers | List, search, create and edit, soft delete, and restore | 2 |
| Products and price history | Product management, price history, and current price as of a selected date | 2 |
| Human Resources | Departments, jobs, employees, job history, employee profiles with job timelines, and salary visibility by right | 3 |
| Sales | Sales headers and line items, price as of the sales date, soft delete, and restore | 4 |
| Payments and balances | Payments against transactions, balance per transaction, and customer balances | 4 |
| Reports | Seven reports with filters, Top N, Print, and Save as PDF | 4 |
| Audit log | Key actions are logged and viewable by the Superadmin | 1 and 4 |

## Roles and Rights

- **Superadmin:** Manages every account, approves users, and designates Admins. The last Superadmin cannot be blocked or removed.
- **Admin:** Manages Users and has full rights in every module.
- **User:** Can access only the modules and actions granted through the Rights dialog.
- Permissions are checked on the server, not only hidden in the interface.

## Technology Stack

- **Front end:** HTML, CSS, and JavaScript
- **Database and authentication:** Supabase
- **Hosting and deployment:** Cloudflare Workers
- **Version control and project management:** GitHub and GitHub Projects

## Installation and Local Setup

The application is a static HTML, CSS, and JavaScript project. It does not require a Node.js package installation or a build command for local preview.

### Prerequisites

- Git
- A modern web browser
- Visual Studio Code (recommended)
- The VS Code Live Server extension, or another local HTTP server

### Steps

1. **Clone the repository.**

   ```bash
   git clone https://github.com/fionaamil-code/2BSIT-1.git
   ```

2. **Open the project folder.**

   ```bash
   cd 2BSIT-1
   ```

   Open this folder in Visual Studio Code.

3. **Check the Supabase configuration.**

   The application reads its Supabase project URL and publishable/anon key from `config.js`. The repository includes the project's current configuration. If you are setting up your own Supabase project, replace those values with your own project URL and public client key from **Supabase Dashboard → Project Settings → API**.

   Do not place a Supabase `service_role` key or other secret credentials in browser-side files. Keep database access protected by the project's Row Level Security policies.

4. **Run the application through a local web server.**

   In Visual Studio Code, open the project folder, right-click the appropriate starting HTML page (for example, `login.html`), and select **Open with Live Server**. You can also use another local HTTP server. Avoid opening the HTML file directly with a `file://` URL.

5. **Access the application.**

   Use the local URL provided by Live Server. To access the deployed application, visit:

   **[https://mgabai.hope-wbm.workers.dev/](https://mgabai.hope-wbm.workers.dev/)**

> **Note:** Local setup uses the Supabase project configured in `config.js`. A separate Supabase project requires its own database schema, functions, policies, and authentication configuration before all modules will work.

## Repository Structure

| Path | Contents |
|---|---|
| `.github/` | Pull request template and issue templates |
| `docs/` | Roadmap, working agreement, Definition of Done, role guide, sprint documents, design, testing, and development log |
| `docs/sprint-1/` to `docs/sprint-4/` | Planning notes, mid-sprint checks, impediment logs, reviews, and retrospectives |
| `docs/design/` | Sitemap, design system, wireframes, and mockups |
| `docs/testing/` | Test plans, test cases, test results, and bug summaries |
| `docs/devlog/` | Development log |
| `config.js` | Supabase project connection settings |
| `login.html`, `register.html`, and other HTML files | Application pages and module interfaces |
| JavaScript files | Authentication, data access, and module functionality |

## How We Work

- Scrum was followed across four sprints of ten sprint days each, tracked through the GitHub Projects board.
- Each task is tracked through an issue and a corresponding pull request.
- Pull requests are linked to their issues using `Closes #n`, reviewed by a teammate other than the author, and merged into `main`.
- Work is organized by team roles: Scrum Master, Developer, UI/UX Designer, Tester, and Database Administrator.
- The `main` branch is protected against direct commits.
- Bugs are tracked as GitHub issues using the `bug` label.

## Documentation

- [Roadmap](docs/roadmap.md)
- [Working Agreement](docs/working-agreement.md)
- [Definition of Done](docs/definition-of-done.md)
- [Role Guide](docs/role-guide.md)
- Sprint documents: [Sprint 1](docs/sprint-1), [Sprint 2](docs/sprint-2), [Sprint 3](docs/sprint-3), [Sprint 4](docs/sprint-4)
- [Testing](docs/testing)
- [Design](docs/design)

## Security Notes

- Passwords are managed through Supabase Authentication.
- Password reset links are time-limited and intended for one-time recovery.
- Blocked and pending users cannot sign in.
- Salary and job history are visible only to users with the View Job History right.
- Deletes are implemented as soft deletes with a status and timestamp.
- Never expose service-role keys or other private credentials in client-side code.

## Project Status

| Sprint | Focus | Status |
|---|---|---|
| 1 | Database, authentication, User Management, and Rights | Complete |
| 2 | Customers and Products | Complete |
| 3 | Human Resources | Complete |
| 4 | Sales, payments, reports, audit log, and release | Complete |
