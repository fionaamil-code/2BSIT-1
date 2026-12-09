# Sprint 4 Review and Retrospective

## 1. Sprint goal
Complete the HOPE ERP: Sales with line items and price as of the sales date, payments and balances, the seven reports, the audit log viewer, full regression and end-to-end testing, and the release.

## 2. Sprint review

### Results
| Status | Count |
|---|---|
| Merged | 29 / 30 (30 / 30 when this PR is merged) |
| Not completed | 0 (after this PR) |
| Carryover from Sprint 3 | None (no carryover) |

### Results by role
| Role | Member | Merged / total |
|---|---|---|
| Scrum Master | Fiona Joy M. Amil | 4/5 (5/5 with this PR) |
| UI/UX Designer | Dorothy Faith P. Cosa | 5/5 |
| DB Admin | Bervelyn Kim M. Dollesin | 6/6 |
| Developer | Xyd Roddney M. Caberto | 8/8 |
| Tester | Tester (see task sheet) | 6/6 |

### Task-by-task status
| Task ID | Task | Owner | Due day | Status | PR |
|---|---|---|---|---|---|
| S4-SM-01 | Sprint 4 planning notes and board | Amil | 1 | Merged | Merged PR |
| S4-DBA-01 | Query: sales totals and line amounts | Dollesin | 2 | Merged | Merged PR |
| S4-UIX-01 | Wireframes: sales entry and line items | Cosa | 2 | Merged | Merged PR |
| S4-DEV-01 | Sales list with search and New Sale header | Caberto | 3 | Merged | Merged PR |
| S4-UIX-02 | Wireframes: payment and balance screens | Cosa | 3 | Merged | Merged PR |
| S4-DBA-02 | Payment balance view | Dollesin | 4 | Merged | Merged PR |
| S4-UIX-03 | Report screens and audit-viewer design | Cosa | 4 | Merged | Merged PR |
| S4-DEV-02 | Sale details: add, edit and delete line items | Caberto | 5 | Merged | Merged PR |
| S4-DBA-03 | Report queries | Dollesin | 5 | Merged | Merged PR |
| S4-TST-01 | Test cases: sales transaction and price-as-of-date | Tester | 5 | Merged | Merged PR |
| S4-UIX-04 | Hi-fi mockups and handoff notes | Cosa | 5 | Merged | Merged PR |
| S4-SM-02 | Mid-sprint check and impediment log | Amil | 5 | Merged | Merged PR |
| S4-DEV-03 | Record payment against a transaction | Caberto | 6 | Merged | Merged PR |
| S4-DEV-04 | Reports part 1 | Caberto | 6 | Merged | Merged PR |
| S4-DBA-04 | Audit log query with filters | Dollesin | 6 | Merged | Merged PR |
| S4-DEV-05 | Reports part 2 | Caberto | 7 | Merged | Merged PR |
| S4-DEV-06 | Balance view per transaction and customer | Caberto | 7 | Merged | Merged PR |
| S4-DBA-05 | Verify delete rules for sales with details or payments | Dollesin | 7 | Merged | Merged PR |
| S4-TST-02 | Payment and balance tests | Tester | 7 | Merged | Merged PR |
| S4-DEV-07 | Sales soft delete and restore | Caberto | 8 | Merged | Merged PR |
| S4-TST-03 | Report tests: all seven reports | Tester | 8 | Merged | Merged PR |
| S4-TST-04 | End-to-end test | Tester | 8 | Merged | Merged PR |
| S4-SM-03 | Release checklist and demo script | Amil | 8 | Merged | Merged PR |
| S4-DEV-08 | Audit log viewer for superadmin | Caberto | 9 | Merged | Merged PR |
| S4-DBA-06 | Final DB review: rebuild, backup, docs | Dollesin | 9 | Merged | Merged PR |
| S4-TST-05 | Full regression across all modules | Tester | 9 | Merged | Merged PR |
| S4-TST-06 | Final test sign-off report | Tester | 9 | Merged | Merged PR |
| S4-UIX-05 | Final UI consistency and usability pass | Cosa | 9 | Merged | Merged PR |
| S4-SM-04 | Collect final peer evaluations | Amil | 9 | Merged | Merged PR |
| S4-SM-05 | Final review, retrospective and project report | Amil | 10 | In progress | This PR |

Status values: Merged, In review, In progress, Not started.

### Completed deliverables
- **Scrum Master:** Sprint 4 planning notes and board, mid-sprint check and impediment log, release checklist and demo script, final peer evaluations, and the final review, retrospective and project report.
- **UI/UX Designer:** wireframes for sales entry, line items, payments and balances, report screens and the audit-viewer design, hi-fi mockups with handoff notes, and the final UI consistency and usability pass.
- **Developer:** sales list and New Sale header, sale details with line items and price as of the sales date, payments, the balance view, the seven reports with Print and Save as PDF, sales soft delete and restore, and the audit log viewer.
- **Tester:** test cases for sales and price as of the date, payments and balances, all seven reports, the end-to-end test, the full regression across all modules, and the final test sign-off report.
- **DB Admin:** sales totals query, payment balance view, report queries, audit log query, delete rules for sales with details or payments, and the final database review (rebuild from migrations, backup and documentation).

### Not completed
All planned tasks were completed. No tasks are carried over.

### Testing Summary
- All six Sprint 4 Tester tasks (S4-TST-01 to S4-TST-06) are merged, including the end-to-end test, the full regression across all modules and the final sign-off.
- Test cases, results and bugs are in `docs/testing/sprint-4/`. The totals are in the final sign-off report: [`docs/testing/sprint-4/s4-tst-06-final-signoff-report.md`](https://github.com/fionaamil-code/2BSIT-1/blob/main/docs/testing/sprint-4/s4-tst-06-final-signoff-report.md)
- Defects found in testing were reported as `bug` issues, fixed by the Developer and retested.

### Impediments
Summary of `docs/sprint-4/impediment-log.md`:
- **Failing Cloudflare build check.** The Cloudflare Workers Builds check failed on commits in the repository. It did not affect the merged pull requests, and the team checked whether the deployment was needed for the release.
- **Developer workload.** Sales, payments, reports and the audit log viewer made Sprint 4 the heaviest development sprint. Database queries and wireframes were done first so the Developer was not blocked.

## 3. Retrospective
Held at the end of Sprint 4 with the whole team. Everyone answered the same three questions about Sprint 4 and the whole project.

### What went well
- All 30 planned Sprint 4 tasks were merged and no work was carried over, so the project finished with every task done.
- The database work (queries, views and the final database review) was ready early, so the Developer was not blocked as in Sprint 1.
- Wireframes and mockups for sales, payments and reports were ready before the screens were built.
- Testing was done by a different member from the Developer, and the final regression and end-to-end test covered every module.
- Reviews, sprint documents and the board were kept up to date, so the final report could be written from real records.

### What did not go well
- Sprint 4 had the largest workload, and the Developer carried most of the build work (sales, payments, reports and the audit log).
- The Cloudflare build check failed on commits and was not looked at until late, which caused confusion about whether the merges were broken.
- Some rules (such as what a delete should do when related records exist) were still being clarified during testing, as in Sprint 3.
- Final documents (release checklist, demo script, peer evaluations and the final report) all came in the last days of the sprint.

### What we would do differently next time
| Lesson | Why it matters |
|---|---|
| Write the rules for deletes, validation and rights before building each screen | It avoids the defects that testing found in Sprints 2 and 3 |
| Start the release checklist and demo script earlier | The final days were crowded with documents and testing |
| Check every repository check (such as the Cloudflare build) when it first fails | A failing check hides whether a merge is really safe |
| Split build work and test work between different members from the first sprint | Independent testing found problems the builder missed |

## 4. Links
- Board: [Sprint 4 board](https://github.com/users/fionaamil-code/projects/2)
- Merged PRs: https://github.com/fionaamil-code/2BSIT-1/pulls?q=is%3Apr+is%3Amerged
- Release checklist: [`docs/sprint-4/release-checklist.md`](https://github.com/fionaamil-code/2BSIT-1/blob/main/docs/sprint-4/release-checklist.md)
- Demo script: [`docs/sprint-4/demo-script.md`](https://github.com/fionaamil-code/2BSIT-1/blob/main/docs/sprint-4/demo-script.md)
- Final project report: [`docs/final-project-report.md`](https://github.com/fionaamil-code/2BSIT-1/blob/main/docs/final-project-report.md)
