# V98 — Ameen Due / Receipt Statement Calculation Fix

- Daily cash statements deduct the original Ameen booking amount on the booking date, even when the due is paid later.
- Ameen receipts are credited only to the receiving user's statement on the actual receipt date.
- Same-day booking and receipt are both reflected (deduction plus receipt); no extra neutralizing subtraction is applied.
- Legacy receipt records without a stored `locationId` use the linked booking's location for branch filtering, so receipts remain visible in the correct daily entries and summary.
- The Special Ledger continues to calculate the outstanding balance from total due minus receipts.
- No database schema changes, data migrations, record deletions, or database resets. Only Ameen statement calculations and receipt visibility were changed.

# V96 — Ultrasound Module Retirement (CEO Dashboard Navigation Restored)

- Correction: Restored the CEO Dashboard navigation tab and its authorized view-loading route. The CEO Dashboard UI and data functions were present; the V96 navigation wiring had inadvertently omitted the entry point.
- Ultrasound remains removed. No other module or data behavior is intentionally changed.

- Permanently removed the Ultrasound screen, navigation entry, client-side workflow, and Ultrasound API routes.
- Legacy Ultrasound-only accounts are blocked from logging in; their user records are left untouched to avoid rewriting shared `app_state` data.
- The dedicated Supabase cleanup SQL is supplied separately as `v96_supabase_ultrasound_cleanup.sql`. It drops only the four dedicated Ultrasound tables and is NOT run automatically.
- `app_state`, `app_state_backups`, employee, finance, payroll, branch, reports, and other Lab-Brain records are preserved.
- Existing financial Ultrasound revenue/expense categories and reporting calculations are intentionally retained because they are separate from the retired screen.
- No database reset, automatic deletion, or destructive startup migration is included.

## V95 — Former Employee Status Persistence Fix

- Employee disable/reactivation is persisted through the dedicated status endpoint and remains authoritative across refreshes, logouts, and server restarts.
- Salary/profile and leave-entitlement edits can no longer reactivate an inactive employee as a side effect; only the explicit Re-activate action changes the status back to active.
- Startup normalization reconciles employee profile and employee detail status, retaining the original inactive date and preserving former-employee history.
- If the database write fails, the in-memory employee status is rolled back and the API reports that the change was not committed.
- Existing salary records, loans, employee details, and other application data are preserved. No database reset or destructive migration is included.

## V94 — CEO Combo Chart & Special Allowance Restore

- CEO Revenue & Patient Trend now uses blue revenue bars with a yellow patient-count line, separate left/right scales, and hover values for each series.
- Restored Special Allowance in Monthly Salary Processing after Advance, including live net-salary preview and automatic save payload.
- Special Allowance is included in server-side salary calculation and retained when salary records are recalculated.
- Monthly salary PDF includes a Special Allowance column; salary slips include it in total earnings and net salary.
- Existing records and database are preserved; no database reset or migration is required.

# V93 — CEO Dashboard Interactivity & Trend Readability

- Revenue & Patient Trend now uses a blue Revenue line and a yellow Patient Count line, each with separate scale and exact-value hover tooltips on every monthly point.
- Expense trend sparklines now show abbreviated month labels (Jan, Feb, Mar, etc.) and hover tooltips with the exact monthly amount.
- Branch Revenue Trend uses a normalized per-branch visual scale so smaller branches' movement remains visible; numeric Y-axis values are removed, and each point tooltip shows the actual branch, month, and revenue amount.
- Dashboard KPI cards, charts, expense cards, and insight cards support double-click focus/zoom without navigating away; double-click again or press Escape to restore the original layout.
- Existing Lab-Brain data sources, financial calculations, Admin/Reviewer access restrictions, and database records are preserved. No database migration or reset is included.

---

# V92 — CEO Executive Dashboard Visual Refinement

- Refined the CEO Dashboard to more closely match the approved reference design while retaining the existing Lab-Brain navy/blue and white theme.
- Added circular KPI icons and clearer positive/negative comparison styling.
- Replaced the normalized patient overlay with a dual-axis revenue and patient trend, using separate readable scales.
- Expanded branch performance rows to show revenue, patient count, and revenue growth versus the previous month.
- Replaced department summary tiles with a department revenue donut chart and legend.
- Added coloured icons to expense trend cards and changed Expense Mix to a donut chart with percentage legend.
- Improved spacing, typography, chart hierarchy, responsive layout, and print styling.
- Existing data sources, Admin all-branch/branch selector, Reviewer assigned-branch restriction, and underlying financial calculations remain in place. No database reset or data rewrite is included.

---

# V91 — CEO Executive Dashboard

- Added a compact CEO Executive Dashboard for Admin and Reviewer roles.
- Uses existing management-summary and finance-management data; no new financial tables or data migrations.
- Includes revenue and patient trend, branch performance, department revenue, expense trend cards, expense mix, profit and margin KPIs, and rule-based executive insights.
- Admin can select all branches or an individual branch. Reviewer is restricted to their assigned location in the dashboard data requests.
- Existing reports and financial screens remain available; no records are rewritten or deleted.
- Dashboard figures are derived from current Lab-Brain records; insights are descriptive rules, not autonomous audit conclusions.

## V90 — Date of Joining Visibility & Employee ID Validation

- Added an editable Date of Joining (DOJ) column to Employee Profile & Salary Setup.
- Existing DOJ values are displayed from employee details/profile data; missing dates are visibly labelled “DOJ Missing”.
- Saving employee profiles now persists DOJ to both the employee profile and employee master details, so ID generation reads the same saved date.
- Employee ID generation now stops and lists every employee with a missing/invalid DOJ before generating any new IDs.
- The generation preview remains chronological; existing Employee IDs are not changed.
- Employee Profile PDF now includes Employee ID and Date of Joining.
- No database reset or historical salary/financial record deletion is introduced.

## V89 — Employee Disable Date & Former Employee Workflow

- Fixed Former Employee tab rendering so it displays its own former-employee list instead of falling back to Monthly Salary Processing.
- Disabling an employee now requires a Disable Date in `YYYY-MM-DD` format.
- The selected disable date is saved in employee details and salary profile; the employee remains eligible for the disable-date month and is excluded from salary processing from the following month.
- Existing inactive employees retain their previously recorded Disable Date; reactivation clears the inactive date.
- Existing salary and financial history is preserved; no database reset or record deletion is performed.

## V88 — HR Structuring, Employee IDs & Former Employees

- Added branch/location selection to employee creation and employee profile editing.
- Added initial monthly salary and salary effective month to the Add Employee workflow; saved values are integrated into Employee Profile & Salary Setup.
- Added permanent Employee ID generation for employees with a valid Date of Joining, sorted chronologically with a preview and confirmation.
- Existing Employee IDs are preserved when Date of Joining is later corrected; new employees receive the next available ID after the ID sequence has started.
- Added a Former Employee tab. An employee remains included in the salary month containing their inactive date and is excluded from subsequent months; historical salary records are retained.
- Reviewer accounts can be assigned a branch and the account-management UI includes account location selection and removal actions.
- No database reset or transactional-data deletion is introduced.

## V87 — Branch-Scoped Reviewer Reports

- Reviewer accounts retain their assigned branch during server startup.
- Reviewer login opens the Reports screen directly and loads the assigned branch report without requesting staff-only daily-entry or Ultrasound access endpoints.
- Reviewer navigation is limited to Reports. Report filters, CSV export, and print/PDF output are restricted to the assigned branch at the API boundary.
- Data Safety & Demo and Individual Entry Management controls are Admin-only; backup and demo APIs remain Admin-only.
- Reviewer configuration returns only the assigned branch and its applicable categories.
- Login failures now clear the loading state and return the user to the login screen with an error message.
- No database reset or transactional-data deletion is introduced.

## V86 — Ultrasound Upload, Camera, Correction & Withdrawal Update
- Ultrasound reports now accept common document and image formats instead of PDF-only uploads; ultrasound images accept common image formats.
- Sonographers can attach multiple ultrasound images, and mobile users can use the camera capture control alongside file selection.
- Sonographers can edit patient/lab details and replace report/images while a case is pending review or changes have been requested.
- Every submitted-case edit saves the previous report, primary image, additional images and patient details in a version-history table before updating the active case.
- Any edit clears the prior review comments/sign-off and returns the case to Pending Review so the Sonologist reviews the latest submission.
- Sonographers can withdraw pending or changes-requested cases. Withdrawal is a soft status change; case data and files remain retained rather than being permanently deleted.
- Reviewed/approved cases are protected from direct editing or withdrawal.
- Ultrasound archive export/import includes additional images and preserves withdrawn status. Existing cases and other Lab-Brain modules are not reset.

## V86 — Monthly Salary Employee Search Focus Fix
- Fixed the Monthly Salary Processing employee search so typing multiple characters does not lose focus after each character.
- Search now filters the already-rendered salary rows directly without re-rendering the page on every keystroke.
- Location filtering, salary calculations, inclusion checkboxes, row actions, and saved salary records remain unchanged.
- No database schema change, data migration, or transactional data reset is required.

## V83 — Branch Diagnostic Revenue Category Mapping Fix
- Fixed under-reporting of diagnostic revenue for branches whose Laboratory income category was saved with legacy spelling variants (`Laboraotry`, `Laboraotory`). These categories now map to Laboratory consistently with `Laboratory` and `Lab`.
- Applied the same diagnostic category mapping to Management Report revenue cards, comparisons, drill-downs, trends, location performance, staff performance, financial dashboard allocation, and AI activity classification.
- Expected Closing (Revenue) now uses the same diagnostic-revenue total shown on the Revenue KPI, rather than the broader all-income total.
- Patient counts, Expected Cash accounting, Ameen/Zakat handling, salary records, and existing transaction data are not rewritten. No database schema change or data migration is required.

## V73 — Main Settings Restoration & Employee Management
- Restored the redesigned Main Settings interface from the working settings build without changing the current Salary & Fixed Expenses implementation.
- Main Settings long lists now remain hidden until searched/filtered, with section search boxes and account/location filters.
- Employees section includes Add Employee popup with Full Name, Department, Designation, Date of Joining and Account Number.
- Employee records support View, Edit, Disable/Enable and Delete; deleting an employee removes only the active master entry while preserving historical salary/financial records.
- Staff/Reviewer/Admin Accounts use the compact searchable interface with Add Account popup.
- Existing V72 salary checkbox/financial functionality and all existing data are preserved.

## V67 — Settings & Employee Management UI Update
- Redesigned Settings → Employees List into a compact searchable interface with Add Employee popup, View/Edit/Delete and Disable/Enable controls.
- Added employee master details: Full Name, Department, Designation, Date of Joining and Account Number.
- Added employee location filter and search; disabled/removed employees are kept out of active salary/loan processing while historical salary records remain preserved.
- Added Designation to Employee Profile & Salary Setup.
- Salary slips now include Designation, Date of Joining and Account Number when available.
- Redesigned Staff, Reviewer & Admin Accounts into a compact searchable/filterable section with Add Account popup.
- Added search boxes to long Settings sections and finance setup lists to make long lists easier to find.
- Existing data, salary records, loans, financial dashboard calculations and other Lab-Brain functionality are preserved. No transactional reset is performed.



## V66 — Salary & Loan Processing Update
- Replaced Leave Entitlement setup with Loan Setup only.
- Loan Setup uses Employee, Loan Amount, Monthly Installment, Installments Already Paid, Remaining Loan and optional remarks.
- Monthly Salary Processing columns are now Employee, Basic Salary, Advance, Absent, Late, Deduction, Loan Deduction, Remaining Loan, Net Salary and Salary Slip.
- Salary input values auto-save after editing; no per-row Save button is required.
- Loan deduction defaults to the planned installment but remains editable and is included in Net Salary.
- Net Salary and Remaining Loan update immediately while typing.
- Employees with no monthly salary record still use configured Basic Salary and planned loan deduction for Net Salary and Financial Dashboard calculations.
- Financial Dashboard salary expense now automatically reflects calculated salaries even before a monthly row is manually edited.
- Existing leave/loan records and other Lab-Brain functionality are preserved; no transactional reset is performed.
# Lab-Brain V36

V26 is based on V25 and preserves the existing configuration model and business features.

## Included fixes
- Ameen bookings are not revenue; pending Ameen reduces Expected Cash.
- Ameen receipts increase the receiving user's current-day Expected Cash and do not create new revenue.
- Partial Ameen payments reduce the remaining pending balance and keep the due in the pending list until fully cleared.
- Ameen booking cash impact is scoped to the original booking user's portfolio; another user's cash is not reduced by that booking.
- Ameen pending lookup remains location-wide so another user can receive an existing due.
- Management can remove Ameen bookings/receipts without the Staff date restriction.
- Reports use Ameen pending balance rather than gross Ameen booking amount for Expected Cash.
- Added working Management Individual Entry Manager for deleting transactional records.
- Added no-cache headers for the deployed HTML to reduce stale-browser frontend issues.

## One-time deployment cleanup
On the first boot of V26, transactional records are cleared once while configuration is preserved. The cleanup affects:
- normal income/expense entries
- online entries and legacy online amounts
- manual refund entries and legacy refund amounts
- Ameen bookings/receipts
- patient counts
- handovers
- demo-data tracking

It does NOT clear:
- users/accounts/roles
- locations
- categories
- employees
- vendors
- doctors
- custom lists

A database migration flag prevents the cleanup from repeating on normal restarts.


## V28 performance and save reliability
- Normal entries remain silent after a successful save; the UI updates only after the server confirms the durable Postgres write.
- Entry-save failures show a specific "Not saved" indication.
- Cash handover shows a green "Saved ✓" confirmation after the durable save is confirmed.
- The Postgres persistence path was optimized to perform the main write and pre-change safety snapshot in one database round-trip; backup trimming is deferred/occasional and never blocks the confirmed main write.
- No card layout, settings model, category/location model, or existing business functionality was intentionally changed.


## V34 developments
- My Entries now shows the selected linked-list person/item under the Category (for example, Advance — employee name or Vendor — vendor name), while Who / Vendor continues to identify who entered the record.
- Print Summary now places Daily Summary and Cash Handover side-by-side, followed by My Entries, with compact print styling intended to fit a single A4 page and remain suitable for A3 printing.
- Management Reports no longer show Staff Performance or Cash Mismatch/Handover history by default; both are available as optional detailed reports with a selectable From/To date range.
- Individual Entry Management now uses Location-wise and Category-wise filters before displaying entries.


## V36 bug fixes
- Admin-selected Staff patient counts can now be viewed and corrected when a specific Staff user is selected; the Patient Count control remains intentionally unavailable when All users is selected because there is no single count to edit.
- Patient count retrieval tolerates legacy/case-variant username keys.
- Monthly trend bars now preserve proportional heights instead of flex-shrinking to nearly equal heights when values differ.
- Admin correction authority remains based on the logged-in Admin role, not the selected Staff account.


## V36 Changes
- Report chart value labels are rendered inside the chart bars/plot area.
- Revenue chart labels use compact K notation (e.g. 200K, 301.5K); expense labels retain full Rs values; patient labels retain whole-number counts.
- Normal entry, Online, Manual Refund, Ameen Booking, and Patient Count UI updates are optimistic for immediate feedback, with confirmed server persistence and rollback/error feedback if the durable save fails.
- Cash handover shows the green Saved ✓ confirmation after a confirmed save.

## V38 developments
- Management Reports keep the existing full-month view as the default and add an optional Specific date mode. Selecting a specific date filters the management report, CSV export, and Individual Entry Management to that single date; existing month reporting remains unchanged.
- Patient Count entry popup no longer pre-fills `0`; the field starts blank so a value such as 10 is entered exactly as 10. A saved zero remains a valid explicit patient count.
- Close Handover now requires an explicitly saved Patient Count first. If the count has not been entered for the day, the system opens a centered "Enter Patient Count" popup and will not close the handover until the user saves a valid whole-number count, including 0 when applicable.
- No transactional data, users, locations, categories, employees, vendors, doctors, custom lists, or existing configuration is cleared or reset by these changes.

## V40 developments
- Added a separate `Special Ledgers` page available to Staff, Reviewer and Admin without exposing Management Reports to Staff.
- Added configurable Special Cards in Admin Settings with per-location assignment. Existing Ameen card is now controlled by the same location assignment configuration; no transactional records are cleared.
- Added Zakaat as a generic Due/Receipt special card with the same cash treatment as Ameen: booking is not revenue, pending due reduces expected cash, and receipt increases cash without creating new revenue.
- Added date-range Special Ledger with Due Ledger, Receiving Ledger, outstanding balances, status, and CSV download.
- Added checkbox-based bulk receipt for multiple pending Ameen/Zakaat dues in one action while preserving individual slip/payment history.
- Added support for future generic special cards using the same Due/Receipt and ledger model.


## V40 fixes
- Special receipts/payments are attached to their actual receiving date in daily entries and cash summary; original due date remains linked for history/ledger.
- Unassigned Ameen cards no longer contribute Ameen fields or cash adjustments to a user's Today view.
- Management Reports support a custom date range in addition to month/single-date modes.
- Management Reports support selecting multiple locations with checkboxes; CSV/report API filters honor the selected locations.

## V43 developments
- Expected Closing cards now project the full current-month closing total. The forecast cannot fall below the current month-to-date pace projection; zero/unavailable historical trend data no longer drags the closing estimate down.
- Admin/Reviewer can view and update Cash Handover for a selected Staff account from Today. Selecting a specific Staff account loads that user's existing handover; Cash Short, Excess Cash and Mismatch Remarks can be corrected and saved. All-user management view does not show a misleading single-user handover.
- Existing transactional data, calculations, Special Ledger, Ameen/Zakaat, user data and normal Staff handover behavior are preserved.

## V44 — Employee Salary & Fixed Expense Management
- Added a management-only Salary & Fixed Expenses page for Admin/Reviewer.
- Existing Settings -> Employees list remains the single source for employee names.
- Added employee profile mapping for Location, Department (Laboratory/X-Ray/Ultrasound/ALL), and monthly salary.
- Added monthly salary processing with automatic employee-linked Advance Salary lookup, absent-day pro-rata deduction, sick/casual leave tracking, manual deduction, and net salary.
- Added browser print / Save as PDF salary slip for each employee/month.
- Added configurable Fixed Expense categories with Location + Department (including ALL) assignment and monthly amounts.
- Added department-level revenue vs salary/fixed-expense allocation view; ALL-department fixed expenses are allocated by department revenue share.
- No transactional data reset or migration was performed. Existing application data structures remain intact; new finance fields are initialized only when absent.


## V46
- Fixed Management Report multi-location checkbox logic.


## V48
- Restructured the Admin/Reviewer **Salary & Fixed Expenses** module into separate in-module sub-tabs without changing existing finance APIs or transactional data.
- Main tab remains **Salary & Fixed Expenses**; inside it: **Settings**, **Monthly Input / Processing**, and **Reports**.
- Settings contains employee salary/location/department mapping and fixed expense category configuration only.
- Monthly Input / Processing contains monthly salary processing and monthly fixed expense amounts only.
- Reports contains the generated Revenue vs Salary & Fixed Expense department report only.
- Existing Lab-Brain visual theme, cards, buttons, tables, colors and typography are preserved.
- No data reset or migration of existing transactional records.

## V47
- Fixed Management Report multi-location checkbox state handling.
- Selecting one location now immediately clears All locations and does not retain other locations.
- Selecting All locations clears all individual location checkboxes.
- Unchecking the last individual location restores All locations.
- Apply locations uses the exact selected location set on the first attempt.

## V49 — Salary Processing, Leave & Loan, Location Filters, Additional Monthly Expenses
- Monthly Salary Processing now supports compact fields for Absent, Sick Leave, Casual Leave, Annual Leave, Late and Manual Deduction.
- Salary calculation is now **Basic Salary - Advance Salary - Manual Deduction - Loan Installment = Net Salary**. No automatic deduction is applied for Absent, Late, Sick, Casual or Annual Leave.
- Added employee leave entitlements for Sick, Casual and Annual Leave; payslips show Assigned, Taken and Remaining balances.
- Added employee loan setup with Loan Amount, Start Month, Monthly Installment and remarks. Monthly installment is reflected in salary and payslip.
- Payslip expanded to include salary deductions, loan details, attendance/leave records and leave balances.
- Added Location filter to Monthly Salary Processing.
- Added Location filter to Monthly Fixed Expense Amounts.
- Added monthly Vendor Payment and Referral Doctor Share input fields, location-wise.
- Financial report now includes Salary, Fixed Expense, Vendor Payment, Referral Doctor Share and Cash Counter Expense deductions in Net Profit calculation.
- Existing data is preserved; no transactional reset or destructive migration is performed.

## V50 — Financial Management Dashboard & Monthly Input Refinement
- Reworked Salary & Fixed Expenses Monthly Input into separate sections: Monthly Salary Processing, Monthly Utilities & Rent, Monthly Vendor Amount, Monthly Referral Doctor Amount.
- Added section totals for each monthly input header.
- Added compact attendance/leave input fields for Absent, Sick Leave, Casual Leave, Annual Leave and Late; monetary fields remain wider.
- Added Financial Dashboard sub-tab with All Locations/location-wise filtering.
- Dashboard Total Revenue = Laboratory + X-Ray + Ultrasound.
- Dashboard separately shows Salary, Utilities & Rent, Vendor Payment, Referral Doctor Share, Cash Counter Expenses, Total Expenses and Net Profit.
- Cash Counter Expenses include all existing user-entered expense entries for the month.
- Existing data and configuration are preserved; no transactional reset.


## V62
- Correctly integrates the V60 frontend changes into the served `public/index.html`.
- Adds the Reports > AI Activity Check UI to the actual deployed frontend.
- Preserves the existing V60 server-side AI endpoint, patient-count validation, and print/handover logic.
- No transactional data reset or migration is performed.


## V62
- Fixed AI Activity Check crash caused by nested generic special-card entry storage.
- AI scan now safely reads `specialCardEntries[cardId][month]` and ignores malformed legacy rows instead of failing the whole check.
- Existing transactional data and V61/V59 functionality are preserved; no reset or deletion is performed.


## V63 development
- Added Admin account Active/Inactive control with login blocking; old records remain preserved.
- Inactive status is tracked with effective-date history so AI Activity Check does not flag former staff after they leave.
- Expanded AI Activity Check with patient-count completeness/anomaly checks, Laboratory/X-ray/Ultrasound completeness and amount anomaly checks, and branch-wide unusually low/no-revenue detection.
- AI remains analysis-only and never edits transactional records.


## Ultrasound workflow module

The Ultrasound module uses separate PostgreSQL tables (`ultrasound_settings` and `ultrasound_cases`) so existing `app_state` financial/configuration records are not rewritten when ultrasound cases are created or reviewed. In Settings, an Admin assigns existing active accounts as Sonographer and Sonologist. The Sonographer submits patient name, lab number, a report file, and an ultrasound image. The Sonologist account is restricted to the Ultrasound screen, where it can review the files, request changes with comments, or sign off the case. The Sonographer can track status, resubmit revised files when changes are requested, and print a reviewed case. Report/image files are stored in PostgreSQL; uploads are limited to 15 MB per file.


## V82 — Revenue Definition, Personal Reports & Activity Monitoring
- Actual diagnostic revenue is Laboratory + X-Ray + Ultrasound only. Muslim Khatri and Roop Rajput remain separate cash-reconciliation entities and are not added to diagnostic revenue or patient count.
- Management Report Revenue KPI, comparison, drill-down, trend, forecast, location performance, staff performance and daily summary use the same diagnostic revenue definition.
- Expected Cash continues to use the existing cash-accounting calculation and is not replaced by the diagnostic revenue figure.
- Staff accounts can open a read-only My Revenue & Patient Report. The API scopes staff requests to the authenticated username; changing query parameters cannot expose another user's entries.
- AI Activity Check no longer flags a zero-revenue branch day or a missing department category by itself. It checks diagnostic revenue/patient completeness and historical user activity patterns, reducing alerts for quiet departments and non-running branches.
- Ameen/Zakat and Muslim Khatri/Roop Rajput cash treatment remains separate from diagnostic revenue.
- Retains the V81 Ultrasound workflow and salary-slip model. No database schema, migration, or existing-record rewrite is included.
- No database schema changes, data migrations, transactional rewrites, or data deletion are included in this release.

## v84 — Salary advance reconciliation fix
- Daily Cash advance entries are the source of truth for monthly salary advances.
- Salary Processing recalculates each employee's monthly advance from current advance expense entries, matching employee and branch and summing multiple entries.
- Previously saved `advanceSalary` values are no longer reused as authoritative values, preventing stale zero/partial amounts from hiding later advances.
- Salary inclusion saves and financial salary summaries use the same recalculated advance amount.
- Existing salary inclusion flags, absence/late inputs, manual deductions, loan deductions, and historical records are preserved.


## v85 focused updates (2026-11-04)

- Reviewer account creation and role changes now require a valid assigned location.
- Reviewer API access is read-only and restricted to approved reporting endpoints; all write/admin/backup/finance endpoints are denied server-side.
- Reviewer configuration response is minimized and does not expose employee profiles, staff accounts, or other branch locations.
- Reviewer report and CSV requests are forced to the account's assigned location on the server.
- Salary processing now includes an employee-name search alongside the location filter.
- Salary slip printout now uses an earnings/deductions layout and conditionally displays loan details only for employees with a loan. It includes employee details, absent/late counts, overtime if a saved overtime amount exists, net salary, and amount in words.
- Employee profile saving now falls back to employee master details for department, designation, joining date, and account number, reducing blank designation synchronization.

### Not yet included in this package

The full HR Letters & Certificates module, one-time chronological Employee ID generation workflow, and full NMDC salary-slip branding/template with leave balances and complete payroll component capture still require implementation and verification. Ultrasound report access for Reviewers is intentionally not enabled until its branch-level data filtering can be verified. Do not treat those items as completed in this release.


## V97 updates
- Settings: location rename is persisted and new locations can be added.
- Daily Revenue: category tabs are de-duplicated using normalized category names; selecting a category includes transactions linked to spelling/spacing variants.
- Employee profiles: Date of Joining is persisted to profile and employee master with fallback preservation when blank submissions occur.
- Former Employees: list is built from employee master, employee details, and profile records; profile saves preserve inactive status and inactive date.
- No database reset, record deletion, or category/transaction ID rewrite is included.
