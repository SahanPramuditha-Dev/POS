# System

[Handbook](../README.md) · [UI patterns](../ui.md) · [Database](../data.md)

All designs are proposals. Shared audit notes may cover adjacent pages. Only the evidence paragraph describes the reference.

## 195 · Plug-Ins

System Management · **Page** — Promo and active filters and flags for payment plugins including bank transfer, pay at store, COD, KOKO and Mintpay.

**Proposed design** · Tenant administrator · [Settings](../ui.md#settings)

Inherited values / scoped override / effective preview. Show a before-and-after diff and save explicitly.

- Fields or columns — Provider, mode, status, capabilities, last check
- Starting tables — [integration](../data.md#integration), [entitlement](../data.md#entitlement)
- Route — `/admin/system/195` · read grant `system.195.read`
- Acceptance check — Validate credentials on server and isolate test configuration.

## 196 · Integrations

System Management · **Limited** — Integrations heading only verified.

**Proposed design** · Tenant administrator · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Provider, supported actions, connection, last check, error
- Starting tables — [integration](../data.md#integration)
- Route — `/admin/system/196` · read grant `system.196.read`
- Acceptance check — Validate credentials on server and isolate test configuration.

## 197 · Cache

System Management · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Tenant administrator · [Settings](../ui.md#settings)

Inherited values / scoped override / effective preview. Show a before-and-after diff and save explicitly.

- Fields or columns — Cache scope, key class, expiry, last refresh
- Starting tables — [preference](../data.md#preference), [audit_event](../data.md#audit_event)
- Route — `/admin/system/197` · read grant `system.197.read`
- Acceptance check — Refreshing one tenant cannot evict another tenant's catalog.
- Codex recommendation — Show cache namespace, age and impacted storefronts. Allow only targeted invalidation with an audit reason.

## 198 · Data Upload

System / Data Uploads · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Tenant administrator · [Import](../ui.md#import)

File picker / mapping / dry run / error rows / commit summary. Retry by import key.

- Fields or columns — Template, version, file, row, target, error, result
- Starting tables — [command_log](../data.md#command_log)
- Route — `/admin/system/198` · read grant `system.198.read`
- Acceptance check — Previewing order data never reserves inventory.
- Codex recommendation — Select a dataset, upload a versioned file, map columns and preview rejected rows. Route order files into the dedicated review queue.

## 199 · Courier City List

System / Data Uploads · **Page** — Courier city search, Excel load and reset.

**Proposed design** · Tenant administrator · [Import](../ui.md#import)

File picker / mapping / dry run / error rows / commit summary. Retry by import key.

- Fields or columns — File, row, city, mapping, result, error
- Starting tables — [command_log](../data.md#command_log), [shipping_rate](../data.md#shipping_rate)
- Route — `/admin/system/199` · read grant `system.199.read`
- Acceptance check — Stage and validate before committing rows.

## 200 · Daraz API

System / API Status · **Page** — Daraz activation status message.

**Proposed design** · Tenant administrator · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Provider, connection state, last successful check, permissions, errors
- Starting tables — [integration](../data.md#integration), [mapping](../data.md#mapping), [outbox](../data.md#outbox)
- Route — `/admin/system/200` · read grant `system.200.read`
- Acceptance check — Retry only failed mappings with stable external keys.

## 201 · Sales API

System / API Status · **Page** — Invoice sync status, dates, search, export, Sync All, invoice number, reference, gross, discount and net.

**Proposed design** · Tenant administrator · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Invoice, reference, gross, discount, net, sync status
- Starting tables — [integration](../data.md#integration), [mapping](../data.md#mapping), [outbox](../data.md#outbox), [invoice](../data.md#invoice)
- Route — `/admin/system/201` · read grant `system.201.read`
- Acceptance check — Retry only failed mappings with stable external keys.

## 202 · Shopify API

System / API Status · **Limited** — Shopify destination opened without identifiable page-specific controls.

**Proposed design** · Tenant administrator · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Provider, connection state, last successful check, permissions, errors
- Starting tables — [integration](../data.md#integration), [mapping](../data.md#mapping), [outbox](../data.md#outbox)
- Route — `/admin/system/202` · read grant `system.202.read`
- Acceptance check — Retry only failed mappings with stable external keys.

## 203 · Meta Catalog

System / API Status · **Page** — Meta activation status and activate option.

**Proposed design** · Tenant administrator · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Provider, connection state, last successful check, permissions, errors
- Starting tables — [integration](../data.md#integration), [mapping](../data.md#mapping), [outbox](../data.md#outbox)
- Route — `/admin/system/203` · read grant `system.203.read`
- Acceptance check — Retry only failed mappings with stable external keys.

## 204 · Meta Catalog Sync

System / API Status · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Tenant administrator · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Provider, remote key, local SKU or invoice, last sync, error
- Starting tables — [integration](../data.md#integration), [mapping](../data.md#mapping), [outbox](../data.md#outbox)
- Route — `/admin/system/204` · read grant `system.204.read`
- Acceptance check — A retry sends only unresolved records and never duplicates remote items.
- Codex recommendation — Compare local and remote catalog revisions. Show additions, price changes, removals and rejected items before publishing.

## 205 · UberEATS API

System / API Status · **Page** — Uber Eats product mapping, search, sync status, local product and price, remote item, holiday hours, availability check, preview and menu publication.

**Proposed design** · Tenant administrator · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Local product, remote item, price, availability, menu, sync status
- Starting tables — [integration](../data.md#integration), [mapping](../data.md#mapping), [sku](../data.md#sku)
- Route — `/admin/system/205` · read grant `system.205.read`
- Acceptance check — Retry only failed mappings with stable external keys.

## 206 · UberEATS Payouts

System / API Status · **Page** — Payout period, settled orders, latest report request, payout date, remote order, local bill, gross, commission, fees, refunds and paid amount.

**Proposed design** · Tenant administrator · [Reconcile](../ui.md#reconcile)

Expected and actual columns / difference / explanation / approval. Preserve a locked snapshot.

- Fields or columns — Period, remote order, local bill, gross, fees, refunds, net, gap
- Starting tables — [payout](../data.md#payout), [sales_order](../data.md#sales_order)
- Route — `/admin/system/206` · read grant `system.206.read`
- Acceptance check — Flag unmatched and partially settled orders.

## 207 · PickMe API

System / API Status · **Page** — PickMe mapping, sync status, search, CSV export, image, reference, product code, local and remote names and prices, category.

**Proposed design** · Tenant administrator · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — SKU, image, remote name, local price, remote price, status
- Starting tables — [mapping](../data.md#mapping), [sku](../data.md#sku)
- Route — `/admin/system/207` · read grant `system.207.read`
- Acceptance check — Validate currency and required fields before export.

## 208 · Approval Center

System · **Page** — Approvals searchable by ID, requester or request title. Details, type, priority, status and date.

**Proposed design** · Independent reviewer · [Queue](../ui.md#queue)

Age and state filters / selectable rows / selected count / transition review. Show each rejected row.

- Fields or columns — Requester, target, priority, age, reviewer, decision
- Starting tables — [approval](../data.md#approval), [audit_event](../data.md#audit_event)
- Route — `/admin/system/208` · read grant `system.208.read`
- Acceptance check — Prevent self-approval and invalidate changed requests.

## 209 · Sent Emails

System · **Page** — Sent email and SMS logs filter by date and recipient email or number, with reset.

**Proposed design** · Tenant administrator · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Recipient mask, subject, template, sent time, delivery status
- Starting tables — [notification](../data.md#notification)
- Route — `/admin/system/209` · read grant `system.209.read`
- Acceptance check — Keep message content private and delivery retries idempotent.

## 210 · Sent SMS

System · **Page** — Sent email and SMS logs filter by date and recipient email or number, with reset.

**Proposed design** · Tenant administrator · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Phone mask, template, sent time, delivery status
- Starting tables — [notification](../data.md#notification)
- Route — `/admin/system/210` · read grant `system.210.read`
- Acceptance check — Keep message content private and delivery retries idempotent.

## 211 · Scheduled Tasks

System · **Page** — Scheduled date range and recipient, template, job type, booking number or customer name search. Filter and reset.

**Proposed design** · Tenant administrator · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Schedule, recipient mask, booking reference, job type, template, status
- Starting tables — [notification](../data.md#notification)
- Route — `/admin/system/211` · read grant `system.211.read`
- Acceptance check — Keep message content private and delivery retries idempotent.

## 212 · Template Builder

System · **Page** — Built-in invoice, sales order, job note and quotation layouts. New layout, clone and default selection.

**Proposed design** · Tenant administrator · [Studio](../ui.md#studio)

Version list / editor / preview. Save a draft, compare to live, then publish an approved revision.

- Fields or columns — Document, layout, version, default, preview
- Starting tables — [content_revision](../data.md#content_revision), [preference](../data.md#preference)
- Route — `/admin/system/212` · read grant `system.212.read`
- Acceptance check — Issued documents must retain their original layout.

## 213 · General Settings

System · **Page** — Web, invoice, invoice print and outlet settings. Publishing availability and in-stock-first product ordering.

**Proposed design** · Tenant administrator · [Settings](../ui.md#settings)

Inherited values / scoped override / effective preview. Show a before-and-after diff and save explicitly.

- Fields or columns — Outlet, web, publishing, invoice, print, stock priority
- Starting tables — [site](../data.md#site), [preference](../data.md#preference)
- Route — `/admin/system/213` · read grant `system.213.read`
- Acceptance check — Preview effective overrides before applying.

## 214 · Shortcut keys

System · **Page** — Shortcut editing, individual and global resets. Cash input, barcode/search focus, barcode reader, advanced search, invoice save, hold and held bills.

**Proposed design** · Tenant administrator · [Settings](../ui.md#settings)

Inherited values / scoped override / effective preview. Show a before-and-after diff and save explicitly.

- Fields or columns — Context, action, shortcut, default, conflict
- Starting tables — [preference](../data.md#preference)
- Route — `/admin/system/214` · read grant `system.214.read`
- Acceptance check — Detect duplicate combinations and preserve keyboard navigation.
