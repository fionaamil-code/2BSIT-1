# Sprint 4 Planning Notes

**Sprint:** 4 (final sprint)  
**Planning date:** Nov 30, 2026  
**Prepared by:** Fiona Joy M. Amil, Scrum Master  

## Sprint Goal
Complete the HOPE ERP: Sales with line items and price as of the sales date, payments and balances, the seven reports with Print / Save as PDF, the audit log viewer for the Superadmin, full regression and end-to-end testing, and the release (checklist, demo script, final report).

## Scope 
| Role | Member | Tasks | What they deliver |
|---|---|---|---|
| Scrum Master | Fiona Joy M. Amil | 5 | Planning, mid-sprint check, release checklist and demo script, final peer evaluations, final review, retrospective and project report |
| UI/UX Designer | Dorothy Faith P. Cosa | 5 | Wireframes for sales and payments, report and audit-viewer screens, hi-fi mockups, final consistency and usability pass |
| DB Admin | Bervelyn Kim M. Dollesin | 6 | Sales totals query, payment balance view, report queries, audit log query, delete rules for sales, final DB review (rebuild, backup, docs) |
| Developer | Xyd Roddney M. Caberto | 8 | Sales list and header, sale details, payments, reports (two parts), balance view, sales soft delete and restore, audit log viewer |
| Tester | Xyd Roddney M. Caberto | 6 | Sales and price-as-of-date tests, payment and balance tests, all seven reports, end-to-end test, full regression, final sign-off |

## Carryover
| Task ID | Task | Owner | Status at planning |
|---|---|---|---|
| None | - | - | - |


## Order of Work
1. Carryover and database queries (S4-DBA-01, S4-DBA-02, S4-DBA-03).
2. Sales: wireframes, list and header, line items (S4-UIX-01, S4-DEV-01, S4-DEV-02).
3. Payments and balances (S4-DEV-03, S4-DEV-06).
4. Reports (S4-DEV-04, S4-DEV-05).
5. Soft delete, audit log viewer (S4-DEV-07, S4-DEV-08).
6. Final testing and sign-off (S4-TST-03 to S4-TST-06) and release (S4-SM-03 to S4-SM-05).

## Dependencies
- Sales screens need S4-DBA-01 (sales totals query).
- Balance view needs S4-DBA-02 (payment balance view).
- Reports need S4-DBA-03 (report queries) and S4-UIX-03 (report screens).
- The audit log viewer needs S4-DBA-04 (audit log query).
- Final regression and sign-off need every feature merged first.
- The release checklist and demo script need all modules working.

## Risks
See `docs/sprint-3/sprint-4-risk-register.md`. Top risks for this sprint:
| Risk | Mitigation | Owner |
|---|---|---|
| Testing capacity (14 of 30 tasks sit with one person) | Test each feature right after it is merged; share testing | Amil / Caberto |
| Sales and payments are the most complex module | DB queries and wireframes first; check at the mid-sprint check | Caberto |
| Late database work blocks the developer | DB tasks merged by due day | Dollesin |
| Final deliverables rushed at the end | Start the release checklist and demo script early | Amil |

## Working Agreements
- One task per PR, linked with `Closes #n`.
- A teammate who is not the author approves every PR.
- No carryover is allowed past Day 10: this is the last sprint.
- Bugs are `bug` issues with the `sprint-4` label.
- Board is updated the same day a task changes status.

## Capacity Check
30 new tasks + 0 carried over = 30 tasks. Velocity so far: Sprint 1 25/30 (83%), Sprint 2 29/35 (82%), Sprint 3 36/36 (100%).
