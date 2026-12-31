# Sales

[Handbook](../README.md) · [UI patterns](../ui.md) · [Database](../data.md)

All designs are proposals. Shared audit notes may cover adjacent pages. Only the evidence paragraph describes the reference.

## 065 · Invoice

Sales Management · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Cashier · [Checkout](../ui.md#checkout)

Scan and search / cart lines / sticky total / tender panel. Recover unknown payment status before retry.

- Fields or columns — Barcode, description, quantity, unit price, discounts, tax, amount due, tender, change
- Starting tables — [sales_order](../data.md#sales_order), [order_line](../data.md#order_line), [invoice](../data.md#invoice), [payment](../data.md#payment), [cash_shift](../data.md#cash_shift)
- Route — `/admin/sales/065` · read grant `sales.065.read`
- Acceptance check — A pending payment prevents a second charge and duplicate invoice.
- Codex recommendation — Provide held carts, customer lookup, scan-to-add, split tender and an uncertain-payment recovery panel.

## 066 · Day End

Sales Management · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Shift supervisor · [Reconcile](../ui.md#reconcile)

Expected and actual columns / difference / explanation / approval. Preserve a locked snapshot.

- Fields or columns — Outlet, shift, tender, expected, actual, variance, note
- Starting tables — [cash_shift](../data.md#cash_shift), [cash_event](../data.md#cash_event), [payment](../data.md#payment)
- Route — `/admin/sales/066` · read grant `sales.066.read`
- Acceptance check — Unresolved payment attempts block final close.
- Codex recommendation — List open tills, pending tenders, counted totals, exceptions and reviewer. Capture a signed close snapshot.

## 067 · Daily Reconciliation

Sales Management · **Page** — Daily reconciliation compares system, actual and variance with notes, sales, payment, delivery, return and totals. Run Report, Print and Save Day End are separate actions.

**Proposed design** · Shift supervisor · [Reconcile](../ui.md#reconcile)

Expected and actual columns / difference / explanation / approval. Preserve a locked snapshot.

- Fields or columns — Outlet, shift, tender, expected, actual, variance, note
- Starting tables — [cash_shift](../data.md#cash_shift), [cash_event](../data.md#cash_event), [payment](../data.md#payment)
- Route — `/admin/sales/067` · read grant `sales.067.read`
- Acceptance check — Require a reason for variance and lock closed shifts.

## 068 · Day-End Variance

Sales Management · **Page** — Date range, run report, payment type, receipts, system, actual and variance.

**Proposed design** · Shift supervisor · [Reconcile](../ui.md#reconcile)

Expected and actual columns / difference / explanation / approval. Preserve a locked snapshot.

- Fields or columns — Outlet, shift, tender, expected, actual, variance, note
- Starting tables — [cash_shift](../data.md#cash_shift), [cash_event](../data.md#cash_event), [payment](../data.md#payment)
- Route — `/admin/sales/068` · read grant `sales.068.read`
- Acceptance check — Require a reason for variance and lock closed shifts.

## 069 · Online Orders

Sales Management · **Page** — Online and sales order views show cancellation switches, date range, search and export.

**Proposed design** · Cashier · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Channel, order, customer, date, amount, payment, shipment, reason
- Starting tables — [sales_order](../data.md#sales_order), [order_line](../data.md#order_line), [shipment](../data.md#shipment)
- Route — `/admin/sales/069` · read grant `sales.069.read`
- Acceptance check — Keep cancellation history and release only unfulfilled reservations.

## 070 · Sales Orders

Sales Management · **Page** — Online and sales order views show cancellation switches, date range, search and export.

**Proposed design** · Cashier · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Channel, order, customer, date, amount, payment, shipment, reason
- Starting tables — [sales_order](../data.md#sales_order), [order_line](../data.md#order_line), [shipment](../data.md#shipment)
- Route — `/admin/sales/070` · read grant `sales.070.read`
- Acceptance check — Keep cancellation history and release only unfulfilled reservations.

## 071 · Cancellations

Sales Management · **Page** — Cancellation code, reason and submit. No cancellation was requested.

**Proposed design** · Cashier · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Reason code, description, active, effective date
- Starting tables — [preference](../data.md#preference), [audit_event](../data.md#audit_event)
- Route — `/admin/sales/071` · read grant `sales.071.read`
- Acceptance check — Retire used reasons without rewriting order history.

## 072 · Order Summary

Sales Management · **Page** — Product, dates, bill and customer filters. Channel, items, invoice, courier, tracking, note, payment type, invoice and exchange dates, creator, discounts, exchanges and delivery amounts. Export and print.

**Proposed design** · Cashier · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Channel, order, customer, date, amount, payment, shipment, reason
- Starting tables — [sales_order](../data.md#sales_order), [order_line](../data.md#order_line), [shipment](../data.md#shipment)
- Route — `/admin/sales/072` · read grant `sales.072.read`
- Acceptance check — Keep cancellation history and release only unfulfilled reservations.

## 073 · Cash Float

Sales / Cashier · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Cashier · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Shift, event type, amount, reason, operator, reference
- Starting tables — [cash_shift](../data.md#cash_shift), [cash_event](../data.md#cash_event)
- Route — `/admin/sales/073` · read grant `sales.073.read`
- Acceptance check — A second opening on the same active till is rejected.
- Codex recommendation — Count opening denominations and compare with prior handover. Record who accepted the float.

## 074 · Cash In

Sales / Cashier · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Cashier · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Shift, event type, amount, reason, operator, reference
- Starting tables — [cash_shift](../data.md#cash_shift), [cash_event](../data.md#cash_event)
- Route — `/admin/sales/074` · read grant `sales.074.read`
- Acceptance check — Cash in increases drawer balance without increasing revenue.
- Codex recommendation — Record reason, cash source, amount, shift and receipt reference. Distinguish transfers from sales.

## 075 · Cash Withdraw

Sales / Cashier · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Cashier · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Shift, event type, amount, reason, operator, reference
- Starting tables — [cash_shift](../data.md#cash_shift), [cash_event](../data.md#cash_event)
- Route — `/admin/sales/075` · read grant `sales.075.read`
- Acceptance check — An above-limit withdrawal stays pending until separate approval.
- Codex recommendation — Capture withdrawal reason, recipient, destination safe and supervisor threshold. Show cash remaining.

## 076 · Cashier Balance

Sales / Cashier · **Page** — Balance and shift views have date bounds, search, export and print. Shift adds reference, user, cancellation, delivery charge and sales by store, web, Facebook, Instagram, WhatsApp, Viber, email and phone.

**Proposed design** · Shift supervisor · [Reconcile](../ui.md#reconcile)

Expected and actual columns / difference / explanation / approval. Preserve a locked snapshot.

- Fields or columns — Cashier, opened, closed, float, inflows, withdrawals, balance
- Starting tables — [cash_shift](../data.md#cash_shift), [cash_event](../data.md#cash_event)
- Route — `/admin/sales/076` · read grant `sales.076.read`
- Acceptance check — Tie each movement to one shift.

## 077 · Cashier Shift

Sales / Cashier · **Page** — Balance and shift views have date bounds, search, export and print. Shift adds reference, user, cancellation, delivery charge and sales by store, web, Facebook, Instagram, WhatsApp, Viber, email and phone.

**Proposed design** · Shift supervisor · [Reconcile](../ui.md#reconcile)

Expected and actual columns / difference / explanation / approval. Preserve a locked snapshot.

- Fields or columns — Cashier, opened, closed, float, inflows, withdrawals, balance
- Starting tables — [cash_shift](../data.md#cash_shift), [cash_event](../data.md#cash_event)
- Route — `/admin/sales/077` · read grant `sales.077.read`
- Acceptance check — Tie each movement to one shift.
