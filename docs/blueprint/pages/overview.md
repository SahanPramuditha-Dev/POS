# Overview

[Handbook](../README.md) · [UI patterns](../ui.md) · [Database](../data.md)

All designs are proposals. Shared audit notes may cover adjacent pages. Only the evidence paragraph describes the reference.

## 000 · Sales Overview

Dashboard · **Page** — Outlet, POS and web channel selection, time period. Daily sales, exchange redemptions and returns, refunds, delivery charges and discounts. Average order value, stock quantity and value, orders, SKUs and product counts. Period comparisons for net sales and gross profit. Top products and selling categories by revenue, top stock categories by units and value. Channel breakdown by invoice count, net sales and share. Fulfillment pipeline shows new orders, ready to pack, packed, dispatched and delivered. Delays over 72 hours are flagged at intermediate stages. Returned and cancelled counts and rates appear separately. Employee sales, orders, cancellations and conversion from created through finalized to invoiced sales orders. E-commerce funnel tracks page views, purchases, conversion, cart rate, daily trend and checkout drop-off. Shared header shows branch context, Approval Center and GC Sense. Assistant prompts cover invoices, returns, product visibility, stock counts and product creation.

**Proposed design** · Owner · [Board](../ui.md#board)

Scope bar / KPI strip / trend comparison / exceptions. Inspect an exception with the same filters.

- Fields or columns — Channel, outlet, dates, net sales, orders, AOV, stock, delay
- Starting tables — [invoice](../data.md#invoice), [order_line](../data.md#order_line), [shipment_event](../data.md#shipment_event), [stock_event](../data.md#stock_event)
- Route — `/admin/overview/000` · read grant `overview.000.read`
- Acceptance check — Count each invoice once even with split tenders.

## 001 · P&L Overview

Dashboard · **Page** — Outlet, sales channel, reporting period, date range calendar and preset period were visible. Financial calculations were not verified.

**Proposed design** · Owner · [Board](../ui.md#board)

Scope bar / KPI strip / trend comparison / exceptions. Inspect an exception with the same filters.

- Fields or columns — Revenue, cost of goods sold, gross profit, operating expense, net income
- Starting tables — [journal](../data.md#journal), [posting](../data.md#posting), [ledger_account](../data.md#ledger_account)
- Route — `/admin/overview/001` · read grant `overview.001.read`
- Acceptance check — Exclude drafts and show source freshness.
