# Hope, Inc. ERP – Final Test Sign-Off Report

**Project:** Hope, Inc. ERP  **Sprint:** 4 (final)  **Prepared by:** `<name>`, QA / Tester  **Date:** `<date>`
**Final build tested:** `<build / commit>`  **Environment:** `<browser, server, database>`

## 1. Scope

Modules tested: Accounts and User Management, Rights, Customers, Products and Price history, Human Resources (Departments, Jobs, Employees, Job history), Sales, Payments and Balances, Reports (7), Audit log.

## 2. Test summary

| Sprint / area | Cases run | Passed | Failed | Blocked | Pass rate |
|---------------|-----------|--------|--------|---------|-----------|
| Sprint 1 regression | | | | | |
| Sprint 2: Customers | | | | | |
| Sprint 2: Products and Price history | | | | | |
| Sprint 2: Soft delete and restore | | | | | |
| Sprint 2: Permissions | | | | | |
| Sprint 4: Sales and price as of date | | | | | |
| Sprint 4: Payments and Balances | | | | | |
| Sprint 4: Reports | | | | | |
| End-to-end test | | | | | |
| Full regression | | | | | |
| **Total** | | | | | |

## 3. Bug summary

| Severity | Found | Fixed and verified | Open |
|----------|-------|--------------------|------|
| Critical | | | |
| High | | | |
| Medium | | | |
| Low | | | |
| **Total** | | | |

### Open bugs

| Bug ID | Title | Severity | Module | Workaround | Planned action |
|--------|-------|----------|--------|------------|----------------|
| | | | | | |

## 4. Requirement coverage

| Requirement | Covered by | Status |
|-------------|------------|--------|
| Price is taken as of the sales date | SAL-09 to SAL-14 | Pass / Fail |
| Payment cannot exceed balance | PAY-05 | Pass / Fail |
| Server enforces rights (not just hidden buttons) | PER-01 to PER-09, RPT-22, RPT-23 | Pass / Fail |
| Soft delete, restore and delete guard | DEL-01 to DEL-16 | Pass / Fail |
| All 7 reports with Print and Save as PDF | RPT-01 to RPT-27 | Pass / Fail |
| Audit log is read-only and Superadmin only | REG-19, REG-20 | Pass / Fail |
| At least one active Superadmin remains | REG1-26 | Pass / Fail |

## 5. Known issues and risks

- `<issue or risk>`
- `<issue or risk>`

## 6. Not tested / limitations

- `<for example: browsers, large data volumes, performance>`

## 7. Recommendation

☐ **Approved for release** (no open Critical or High bugs)
☐ **Approved with known issues** (listed in section 3)
☐ **Not approved** (reason: `<reason>`)

## 8. Sign-off

| Role | Name | Signature | Date |
|------|------|-----------|------|
| QA / Tester | | | |
| Project lead | | | |
