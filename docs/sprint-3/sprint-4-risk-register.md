# Sprint 4 Risk Register

**Prepared:** November 23, 2026 (Sprint 3 Day 8)  
**Maintained by:** Fiona Joy M. Amil, Scrum Master

**Sprint 3 position when this was prepared:** 34 of 36 tasks (30 new + 6 carried over from Sprint 2) are merged (94%). The two open tasks are S3-SM-04 (this register and the velocity update) and S3-SM-05 (the Sprint 3 review and retrospective report), both in progress. No Sprint 2 or Sprint 3 work is carried over into Sprint 4.

**Scoring:** Likelihood (1 low - 3 high) × Impact (1 low - 3 high) = Score. 6-9 is high, 3-4 is medium, 1-2 is low.

| ID | Risk | Likelihood | Impact | Score | Mitigation | Owner | Status |
|----|------|-----------|--------|-------|------------|-------|--------|
| R1 | Testing falls behind because Developer and Tester work sits with one person (14 of 30 tasks). Sprint 4 has the heaviest testing: sales, payments, all seven reports, end-to-end, full regression and the final sign-off. The Sprint 3 tests are now merged, which lowers the likelihood from Sprint 2, but Sprint 4 has more test tasks. | 2 | 3 | 6 | Test each feature right after it is merged; split testing between members; second reviewer on every Tester PR. | Amil / Caberto | Open |
| R2 | Sprint 2 or Sprint 3 carryover rolls into Sprint 4 and overloads it. | 1 | 3 | 3 | All Sprint 2 and Sprint 3 tasks except S3-SM-04 and S3-SM-05 are merged, and those two close before Sprint 4 starts. Rule for Sprint 4: no carryover, because it is the last sprint. | Amil | Mitigated |
| R3 | Sales and payments are the most complex module (header, line items, price as of date, payments, balances) and the Developer has 8 tasks. | 2 | 3 | 6 | Start with S4-DBA-01 totals query and S4-UIX wireframes by Day 3; check progress at the mid-sprint check. | Caberto | Open |
| R4 | DB tasks arrive late, as in Sprint 1. Sales queries, payment balance view and report queries block the developer. | 2 | 3 | 6 | DB tasks merged by their due day (S4-DBA-01 Day 2, S4-DBA-02 Day 4, S4-DBA-03 Day 5). | Dollesin | Open |
| R5 | Seven reports with date range, Top N, per-report rights and Print / Save as PDF are a large developer load. | 2 | 2 | 4 | Report queries (S4-DBA-03) and report screens (S4-UIX-03) ready before development starts. | Caberto / Dollesin | Open |
| R6 | Sale and payment data may be wrong (totals, balance, price as of date), which breaks the Top Sales, Top Products and Top Customers consistency check. | 2 | 3 | 6 | Test with demo data; run the consistency check from the Reports screen. | Caberto | Open |
| R7 | Final deliverables (release checklist, demo script, peer evaluations, final report) are rushed at the end. | 2 | 2 | 4 | Start the release checklist at Sprint 4 Day 1; collect peer evaluations by Day 9. | Amil | Open |
| R8 | Security rules are missed in late features (rights enforced only in the UI, secrets in the repo). | 1 | 3 | 3 | Server-side rights tests; check for `.env` and keys before each merge. | Caberto | Open |
| R9 | Sprint 4 is the last sprint, so late problems cannot be moved to another sprint and anything unmerged after Day 10 is not graded. | 2 | 3 | 6 | Finish features by Day 8 and use Days 9-10 for testing, fixes and the release; agree on a scope freeze at the mid-sprint check; drop Could tasks first. | Amil | Open |
| R10 | The Cloudflare Workers Builds check on the repo is failing on commits. If the demo or release depends on that deployment, it may not work on demo day. | 2 | 2 | 4 | Find out whether the Cloudflare deployment is needed; if yes, fix the build settings and re-run the check before the release checklist (Day 8); if no, disconnect it. | Caberto | Open |

## Top Risks to Watch
1. R1 (score 6): testing capacity. It is still the biggest risk because Sprint 4 has six test tasks plus the final sign-off for one person.
2. R3 (score 6): sales and payments are the most complex module.
3. R9 (score 6): no later sprint to absorb problems.

R4 and R6 also score 6. Check R4 at the Sprint 4 mid-sprint check.

Review this register at the Sprint 4 planning (S4-SM-01) and at the Sprint 4 mid-sprint check (S4-SM-02).
