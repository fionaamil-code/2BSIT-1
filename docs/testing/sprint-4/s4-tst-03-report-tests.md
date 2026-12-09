# Sprint 4 – Report Tests (All Seven Reports)

**Project:** Hope, Inc. ERP  **Sprint:** 4  **Role:** QA / Tester  **Tester:** `<name>`  **Build/Date:** `<build>` / `<date>`
**Design reference:** S4 M7 to M13 (one shared report layout)

## A. Report by report

| ID | Report | Test case | Expected result | Result | Notes |
|----|--------|-----------|-----------------|--------|-------|
| RPT-01 | Top Customers by Sales | From 2026-10-01 to 2026-10-31, Top N 10. | Initech $510.00, Acme $234.50, Globex $140.00. Total $884.50. Ranked high to low. | ☐ | |
| RPT-02 | Top Customers by Sales | Top N 2. | Only ranks 1 and 2 shown. Total matches the rows shown. | ☐ | |
| RPT-03 | Top Customers by Sales | Date range with no sales. | Empty-result message, total $0.00, no error. | ☐ | |
| RPT-04 | Product Master List | Open the report. | "This report has no filters." Active products with current price (P-001, P-002, P-003, P-005). Deleted P-004 excluded. | ☐ | |
| RPT-05 | Top Products by Sales Amount | October range, Top N 10. | P-001 $412.50, P-005 $235.00, P-003 $140.00, P-002 $97.00. Qty sold shown. Total $884.50. | ☐ | |
| RPT-06 | Top Products by Sales Amount | Top N 3. | Three rows only. | ☐ | |
| RPT-07 | Active Employees | Open the report. | "No filters" note. Only employees without a separation date. | ☐ | |
| RPT-08 | All Employees | Open the report. | All employees including separated, with Sep date and Status columns. | ☐ | |
| RPT-09 | Employee Job History | Select E-001 and Apply. | Rows newest first: 2023-01-01 $52,000, then 2020-03-01 $45,000, with job and department. | ☐ | |
| RPT-10 | Employee Job History | No employee selected. | Prompt or empty state. No error. | ☐ | |
| RPT-11 | Top Sales | October range, Top N 10. | T-003 $510.00, T-001 $234.50, T-002 $140.00. Total $884.50. | ☐ | |

## B. Common filter and layout checks (repeat on each filtered report)

| ID | Test case | Expected result | Result | Notes |
|----|-----------|-----------------|--------|-------|
| RPT-12 | From date later than To date | Error under the field. Report not run. | ☐ | |
| RPT-13 | Top N = 0, negative, text | Rejected with an error. | ☐ | |
| RPT-14 | Dates are inclusive | A sale on the From date and one on the To date both appear. | ☐ | |
| RPT-15 | Deleted sales are excluded | Delete a sale. Rerun. | The sale no longer counts. | ☐ | |
| RPT-16 | Totals match source screens | Compare with Sales and Balances. | Same figures. | ☐ | |
| RPT-17 | Consistent layout | Compare all seven reports. | Same title, Print, Save as PDF, filters and table layout. | ☐ | |

## C. Per-report rights

| ID | Test case | Expected result | Result | Notes |
|----|-----------|-----------------|--------|-------|
| RPT-18 | User with all 7 report rights | All 7 tabs shown. | ☐ | |
| RPT-19 | User with only Top Customers | Only that tab shown. Others hidden. | ☐ | |
| RPT-20 | User with each single right (7 runs) | Only the matching tab shows and opens. | ☐ | |
| RPT-21 | User with no report rights | Reports menu item and tile are hidden. | ☐ | |
| RPT-22 | Direct URL to a report without the right | Refused. No data shown. | ☐ | |
| RPT-23 | Server check | Request report data directly without the right. | Server refuses. | ☐ | |

## D. Print and Save as PDF

| ID | Test case | Expected result | Result | Notes |
|----|-----------|-----------------|--------|-------|
| RPT-24 | Print (each report) | Print preview shows title, filters used, table and total. No menu or sidebar. | ☐ | |
| RPT-25 | Save as PDF (each report) | PDF downloads with the same content as the screen. | ☐ | |
| RPT-26 | Long table | PDF and print split across pages with readable headers. | ☐ | |
| RPT-27 | Filters in output | The date range and Top N used appear in the printed or PDF report. | ☐ | |

**Summary:** Passed ___ / Failed ___ / Blocked ___  **Bugs raised:** `<IDs>`
