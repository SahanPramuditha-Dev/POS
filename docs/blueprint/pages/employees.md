# Employees

[Handbook](../README.md) · [UI patterns](../ui.md) · [Database](../data.md)

All designs are proposals. Shared audit notes may cover adjacent pages. Only the evidence paragraph describes the reference.

## 156 · New Employee

Employee Management · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Roster manager · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Code, name, designation, outlet, status
- Starting tables — [staff](../data.md#staff), [party](../data.md#party)
- Route — `/admin/employees/156` · read grant `employees.156.read`
- Acceptance check — Creating staff records grants no login permissions.
- Codex recommendation — Capture employee code, title, outlet assignment and employment dates. Offer account invitation separately.

## 157 · Active Employees

Employee / Employee List · **Page** — Active and archived staff show search, export, code, type, designation, name, address, city, primary and secondary contacts, status, edit and delete.

**Proposed design** · Roster manager · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Code, name, designation, outlet, status
- Starting tables — [staff](../data.md#staff), [party](../data.md#party)
- Route — `/admin/employees/157` · read grant `employees.157.read`
- Acceptance check — Deactivation must revoke outlet access separately.

## 158 · Archive Employees

Employee / Employee List · **Page** — Active and archived staff show search, export, code, type, designation, name, address, city, primary and secondary contacts, status, edit and delete.

**Proposed design** · Roster manager · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Code, name, designation, outlet, status
- Starting tables — [staff](../data.md#staff), [party](../data.md#party)
- Route — `/admin/employees/158` · read grant `employees.158.read`
- Acceptance check — Deactivation must revoke outlet access separately.

## 159 · Designation List

Employee · **Page** — Designation search and creation.

**Proposed design** · Roster manager · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Designation, assigned staff count, active, modified
- Starting tables — [staff](../data.md#staff)
- Route — `/admin/employees/159` · read grant `employees.159.read`
- Acceptance check — Reassign active staff before retiring a designation.

## 160 · New Roster

Employee / Roster Manager · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Roster manager · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Employee, outlet, date, start, end, conflicts
- Starting tables — [roster](../data.md#roster), [staff](../data.md#staff)
- Route — `/admin/employees/160` · read grant `employees.160.read`
- Acceptance check — An overnight assignment conflicts with overlapping next-day shifts.
- Codex recommendation — Build weekly shifts with availability, overlap warnings and coverage totals. Show changed assignments before publishing.

## 161 · Roster Month

Employee / Roster Manager · **Page** — Roster month has date selection, Sunday through Saturday columns and month save.

**Proposed design** · Roster manager · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Employee, outlet, date, start, end, conflicts
- Starting tables — [roster](../data.md#roster), [staff](../data.md#staff)
- Route — `/admin/employees/161` · read grant `employees.161.read`
- Acceptance check — Detect overnight overlaps in outlet time.
