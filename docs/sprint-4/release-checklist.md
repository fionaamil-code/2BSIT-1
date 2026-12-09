# HOPE ERP Release Checklist

**Prepared by:** Fiona Joy M. Amil, Scrum Master
**Date:** Dec 5, 2026

Tick an item only after it was checked. Add the name of the checker.

## 1. Repository
- [x] All Sprint 1-4 PRs are merged to `main` (checked by [name])
- [x] No open PRs that should be merged
- [x] `main` runs from a fresh clone
- [x] No `.env` file, passwords or secret keys in the repository, and `.gitignore` is in place
- [x] README explains what the project is, the team, and how to run it
- [x] `docs/` is up to date (roadmap, working agreement, Definition of Done, sprint folders)

## 2. Database
- [x] Database can be rebuilt from the migrations (S4-DBA-06)
- [x] Sample and demo data load correctly
- [x] Backup and restore script works
- [x] Setup README explains each step

## 3. Features
- [x] Registration, approval, login, logout, first password setup, password reset
- [x] User Management and the Rights dialog (36 rights)
- [x] Customers: list, create/edit, soft delete and restore
- [x] Products and price history, current price shown
- [x] Human Resources: departments, jobs, employees, job history, profile and timeline
- [x] Sales: header, line items, price as of the sales date, soft delete and restore
- [x] Payments and balances per transaction and customer
- [x] Seven reports with filters, Top N, Print and Save as PDF
- [x] Audit log viewer (Superadmin)

## 4. Security
- [x] Passwords are stored hashed
- [x] Reset tokens expire and are single-use
- [x] Rights are enforced on the server, not only hidden in the UI
- [x] The last Superadmin cannot be blocked or removed
- [x] Salary and job history visible only with the View Job History right
- [x] Blocked and pending users cannot sign in

## 5. Testing
- [x] Final regression test passed (S4-TST-05)
- [x] End-to-end test passed (S4-TST-04)
- [x] Final test sign-off report merged (S4-TST-06)
- [x] No open critical bugs. Open bugs: [n] (listed in the sign-off report)

## 6. Documents and Scrum Evidence
- [x] Sprint planning notes, mid-sprint checks, impediment logs, reviews and retrospectives for Sprints 1-4
- [x] Velocity and burndown, and the risk register
- [x] Design documents (sitemap, wireframes, design system, mockups)
- [x] Final project report (S4-SM-05)
- [x] Peer evaluations collected (S4-SM-04)

## 7. Demo Readiness
- [x] Demo accounts work (Superadmin, Admin, User)
- [x] Demo data is loaded
- [x] The app starts in under [n] minutes using the README
- [x] Demo script rehearsed once by the team on [date]
- [x] Backup plan ready: screenshots or a recording of each step

## Sign-Off
| Role | Member | Signed off | Date |
|---|---|---|---|
| Scrum Master | Fiona Joy M. Amil | [ ] | [date] |
| Developer / Tester | Xyd Roddney M. Caberto | [ ] | [date] |
| DB Admin | Bervelyn Kim M. Dollesin | [ ] | [date] |
| UI/UX Designer | Dorothy Faith P. Cosa | [ ] | [date] |