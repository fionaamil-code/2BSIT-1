# HOPE ERP Demo Script

**Prepared by:** Fiona Joy M. Amil, Scrum Master
**Length:** about 15 minutes

| # | Presenter | What to do | What to say | Expected result |
|---|---|---|---|---|
| 1 | Amil | Introduce the team, the project and the four roles | "HOPE, Inc. ERP covers customers, products, HR, sales and reports. We worked in four sprints." | Title slide or README shown |
| 2 | Caberto | Register a new user | New users start as Pending and cannot sign in. | Pending user appears in User Management |
| 3 | Caberto | Log in as Superadmin, approve the user, set rights in the Rights dialog | Rights are per action and per module; Superadmin and Admin always have full rights. | User becomes Active with chosen rights |
| 4 | Caberto | Log in as the new user | The sidebar and tiles show only what the user may use. | Only permitted modules appear |
| 5 | Cosa | Show the sitemap, design system and a screen next to its wireframe | "Design came first. Developers built from the wireframes and mockups." | Design and built screen match |
| 6 | Caberto | Customers: search, add, edit, delete and restore | Delete is a soft delete with a status and stamp. | Row moves to Inactive and back |
| 7 | Caberto | Products: add a price, then change it | Price history keeps old prices for old sales. | New current price shown |
| 8 | Caberto | HR: add an employee and a promotion; open the profile | Job history shows as a timeline; salary shows only with View Job History. | Timeline shown; salary hidden for a user without the right |
| 9 | Caberto | Sales: new sale, add line items, check the unit price | Price is looked up as of the sales date; totals are calculated. | Totals correct |
| 10 | Caberto | Record a payment and open the balance | Balance = total minus payments, per transaction and customer. | Balance updates |
| 11 | Caberto | Reports: run Top Customers, Top Products, Top Sales for the same dates; Print / Save as PDF | The three totals should match. | Same grand total |
| 12 | Caberto | Try an action without the right (use the User account) | The server refuses it even if the button is hidden. | Access refused |
| 13 | Caberto | Open the audit log viewer as Superadmin | Rights changes and key actions are logged. | Log entries shown |
| 14 | Dollesin | Show the database: tables, migrations, backup and restore | "The database can be rebuilt from migrations." | Backup file or restore shown |
| 15 | Amil | Show the board, velocity and burndown, and the retrospective actions | "Each sprint's retrospective changed how we worked." | Board and docs shown |
| 16 | Amil | Close: what was delivered and what we learned | [one-sentence summary] | End of demo |

## Backup Plan
- If login fails: show the recording or screenshots.
- If the database is empty: run the demo data script from the setup README.
- If time is short: skip steps 6 and 7, keep steps 2-4, 9-13.

## Questions the Team Should Be Ready For
- How are passwords protected? (salted hashes, expiring single-use reset tokens)
- What stops a User from using a hidden button? (server-side rights check)
- What happens when you delete a customer who has sales? (blocked delete / soft delete)
- What would you do next with more time? (see the final report)