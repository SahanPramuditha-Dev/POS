# Merchant UI specification

Proposed original screens for the merchant app. See [page register](pages.csv) for field order, scope and checks. See [other applications](surfaces.md) for the developer portal and shopping site.

## Shell

Use a 248 px left rail, 64 px contextual header and 24 px page gutters at 1280 px and above. Collapse the rail to a labeled drawer below 1024 px. Below 720 px use 16 px gutters, a single-column form, and a bottom action bar that clears the virtual keyboard. Keep tenant, active outlet and currency visible during any operation. Switching outlet with a draft asks whether to keep it in the old outlet or discard it. Never silently carry draft prices across outlets.

Use Segoe UI with system sans fallback. Title 28/34 semibold, section 20/28, body 16/24, table 14/20 with tabular numerals. Use #122C45 for navigation, #182B42 for text, #006665 for primary actions, #EDF8F8 for selected rows, #FFFFFF for surfaces and #A02532 for errors. Pair color with text and an icon. Use a 4 px spacing unit. Reserve red for irreversible actions and failed validation.

## Shared table contract

|Element|Behavior|
|---|---|
|Scope|Show outlet, channel, date range, time zone and active filter chips above results. Default to the least broad authorized scope.|
|Search|Enter runs search. Debounce suggestions by 300 ms. Hide restricted suggestions. Clear resets query, page and selection.|
|Sorting|Header toggle cycles ascending and descending. Secondary key is stable ID. Return the sort key in the opaque cursor.|
|Paging|25 rows by default with 50 and 100 options. Retain filters on returning from details. Reset cursor on filter changes.|
|Selection|Header checkbox selects only the loaded page. Announce selected count. Across-results actions require explicit scope and a server snapshot.|
|Columns|Sticky identifier, sticky headers, optional column picker. Keep totals and status visible. Use a scrollable region on narrow screens or a summary row with details.|
|Data types|Left-align text and identifiers, right-align decimals. Preserve leading zeros. Show ISO currency in header. Distinguish unknown, zero and redacted values. Display local time with zone on hover and keyboard focus.|
|Footer|Label page subtotals and filtered grand totals separately. Recompute over the same snapshot and only permitted rows.|
|Row actions|Named buttons include record reference for screen readers. Separate inspect, edit, archive and destructive actions. Show references blocking archival.|
|Export|Independent permission, same filter snapshot and redaction as the table. Include generated time, currency and scope. Escape spreadsheet formulas in untrusted text. Short-lived private download.|
|History|Actor, timestamp, previous state, next state, reason and correlation ID. Never link to raw secrets or replay a write.|

## State and accessibility contract

- Loading keeps filter controls available, announces busy status and suppresses stale results. Discard out-of-order responses. Show last successful refresh when offline.
- First-use empty states explain the first permitted action. A filtered empty state offers Clear filters. A denied state gives no record counts. Failure retains inputs and provides a trace reference and safe retry.
- Label every field. Mark required status in text. Errors appear beside inputs and in a linked summary. Keep focus on the first invalid field after review. An unresolved conflict offers compare and reload, never silent overwrite.
- Tab order follows reading order. Use real table headers, skip links, visible focus, live status announcements, keyboard alternatives to dragging, 44 px touch targets, 200% zoom checks and reduced-motion support.
- Confirm posting, refunds, publication, financial close, imports and destructive changes with outlet, count, amount and consequences. Disable repeated clicks while pending. The server must also deduplicate.
- Do not automatically open a setup form from a list link. For an unconfigured integration show its status and a separate permission-checked setup action.

## Board

```text
Sales overview               Outlet v   Channels v   Date v
Net sales     Orders       Average ticket     Available units
Hourly sales vs previous period       | Exceptions by age
Channel / Orders / Revenue / Share    | Top products
New > Picking > Packing > Sent > Delivered     Returns / Voids
```

Select a comparison of equal duration and identify partial periods. Charts have readable tabular equivalents. An exception opens the queue with the date and outlet preserved. Never treat missing cost as zero profit.

## List

```text
Active products                              Add product
Search code or name     Category v     Status v    Columns
[ ] SKU       Title        Variants    Available   State    …
[ ] A-001     Linen tee    4                   8   Active   …
1 selected     Archive selection             Previous / Next
```

Show record summary, dependency warnings and change history in the detail drawer. Keep edit mode explicit. On mobile place SKU and state on the first line and stock and price below.

## Entry

```text
Goods receipt · Draft           Receiving outlet / Warehouse
Supplier *      Purchase order       Invoice ref *      Date
SKU     Ordered    Already received    Receiving    Bin   Cost
Add line                  Discrepancies         Receipt total
Save draft                             Review receipt
```

Validate dependencies in parent-to-child order. A changed warehouse invalidates bins. Show expected and actual values before posting. Unsaved edits survive validation errors. Posted documents are read-only.

## Checkout

```text
Outlet / Till / Open shift / Operator             Connectivity
Scan barcode or find item            Customer / Walk-in
Item       Qty   Price   Discount    Subtotal
                                      Tax / Delivery / Total
Hold bill   Resume held               Take payment
                                      Tender / Paid / Balance
```

Keep scanner focus only in scan mode. An unknown code preserves the cart. Offer explicit quantity control and price override with reason. Switching to tender freezes totals. Display pending, failed or confirmed status separately. A timeout offers Check payment status. Print only after confirmation. On mobile use Cart and Payment steps with a persistent amount due.

## Queue

Show numbered state tabs with counts, oldest first, age text, courier and assigned operator. A scan highlights the matching row. Show mismatches inline. Review selected IDs and proposed transitions. Invalid rows stay selected with reasons. A returned parcel first goes to inspection. See [workflows](workflows.md).

## Report

Place scope and date controls above an explicit Run report button. Mark old results stale when inputs change. Display data cutoff, grouping, currency, metric definitions, table and totals. A drill-down inherits filters. Provide a cancellable background job for long searches. Export never starts on load.

## Studio

Use a left section tree, central device preview and right inspector. Provide desktop/mobile preview, keyboard reorder, draft save, revision compare and separate Publish. Report studios instead select a dataset, allowed measures and chart, then preview in viewer context. Avoid executable merchant HTML.

## Settings

Group inherited, overridden and effective values. Explain unavailable features with the controlling plan or policy. Mask secrets and offer Replace only. Summarize dependencies and require elevated confirmation for sensitive changes. Show last successful change.

## Import

Choose template version and file, map columns, validate, then show accepted, duplicate and rejected rows with line numbers. Preview changes before commit. Present an immutable result and retry only corrected rows. The file picker never commits data.

## Print

Show selected items, media dimensions, printer profile, label content, copies and total physical output. Test alignment using synthetic data. Print and reprint are explicit, logged actions. A retry never issues a second voucher.

## Reconcile

```text
Shift summary     Outlet / Till / Operator / Business date
Tender        Computed        Counted        Difference     Note
Cash             125.00         120.00             -5.00    [   ]
Card              75.00          75.00              0.00
Save count     Submit variance       Approve and close
```

Where blind counting is enabled, hide expected amounts until submission. Present differences by tender before any net figure. Prevent the counter from approving their own exception. Reopening creates a new revision.
