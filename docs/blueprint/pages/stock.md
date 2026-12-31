# Stock

[Handbook](../README.md) · [UI patterns](../ui.md) · [Database](../data.md)

All designs are proposals. Shared audit notes may cover adjacent pages. Only the evidence paragraph describes the reference.

## 027 · Opening Stock

Stock Management · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Stock controller · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Opening date, bin, SKU, quantity, cost, reference
- Starting tables — [stock_event](../data.md#stock_event), [bin](../data.md#bin)
- Route — `/admin/stock/027` · read grant `stock.027.read`
- Acceptance check — Replaying an accepted opening row never adds stock twice.
- Codex recommendation — Stage SKU, lot, bin, opening quantity, unit cost and cutoff. Compare extended values to opening inventory accounts.

## 028 · Purchase Order

Stock Management · **Page** — Purchase order code and date, supplier, requested warehouse, note, status, product, previous and current cost, quantity, cost amount, save and clear.

**Proposed design** · Stock controller · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Supplier, warehouse, SKU, ordered qty, unit cost, total
- Starting tables — [purchase_order](../data.md#purchase_order), [purchase_line](../data.md#purchase_line)
- Route — `/admin/stock/028` · read grant `stock.028.read`
- Acceptance check — Require positive quantities and approved supplier.

## 029 · Goods Received Note

Stock Management · **Page** — Goods receipt code, supplier, cost and profit margins, receipt date, status, invoice number and date, notes, new product, Excel upload, template download, save, print and clear.

**Proposed design** · Stock controller · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Receipt, supplier, PO line, batch, quantity, bin, assignee
- Starting tables — [receipt](../data.md#receipt), [batch](../data.md#batch), [bin](../data.md#bin), [stock_event](../data.md#stock_event)
- Route — `/admin/stock/029` · read grant `stock.029.read`
- Acceptance check — Receive once and keep staging stock unavailable until put away.

## 030 · Put Away Task

Stock Management · **Page** — Put-away user, status, overall note, save, save and print, clear.

**Proposed design** · Stock controller · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Receipt, assigned user, source, target bin, quantity, status, note
- Starting tables — [receipt](../data.md#receipt), [batch](../data.md#batch), [bin](../data.md#bin), [stock_event](../data.md#stock_event)
- Route — `/admin/stock/030` · read grant `stock.030.read`
- Acceptance check — Receive once and keep staging stock unavailable until put away.

## 031 · Current Stock

Stock / Stock View · **Page** — Current stock requires explicit loading and offers item search. History has date range, export and print.

**Proposed design** · Stock controller · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Warehouse, bin, SKU, batch, opening, in, out, reserved, available
- Starting tables — [stock_event](../data.md#stock_event), [reservation](../data.md#reservation)
- Route — `/admin/stock/031` · read grant `stock.031.read`
- Acceptance check — Opening plus signed events must equal closing.

## 032 · Stock History

Stock / Stock View · **Page** — Current stock requires explicit loading and offers item search. History has date range, export and print.

**Proposed design** · Stock controller · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Warehouse, bin, SKU, batch, opening, in, out, reserved, available
- Starting tables — [stock_event](../data.md#stock_event), [reservation](../data.md#reservation)
- Route — `/admin/stock/032` · read grant `stock.032.read`
- Acceptance check — Opening plus signed events must equal closing.

## 033 · Stock Movement

Stock / Stock View · **Page** — Search and date bounds, SKU, title, warehouse opening stock, last receipt quantity and date, balance after receipt, current balance and total sold. Export and print.

**Proposed design** · Stock controller · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Warehouse, bin, SKU, batch, opening, in, out, reserved, available
- Starting tables — [stock_event](../data.md#stock_event), [reservation](../data.md#reservation)
- Route — `/admin/stock/033` · read grant `stock.033.read`
- Acceptance check — Opening plus signed events must equal closing.

## 034 · Inter-Location Transfer

Stock / Stock Transfer · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Stock controller · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Source, destination, SKU, requested, sent, received, variance
- Starting tables — [transfer](../data.md#transfer), [transfer_line](../data.md#transfer_line), [stock_event](../data.md#stock_event)
- Route — `/admin/stock/034` · read grant `stock.034.read`
- Acceptance check — Sending ten and receiving seven leaves three in transit.
- Codex recommendation — Show free units by bin, approved quantity, transfer manifest and remaining in transit. Scan source and destination separately.

## 035 · Outlet Stock Requisition

Stock / Stock Transfer · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Stock controller · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Requesting outlet, fulfilling outlet, SKU, requested, approved, priority
- Starting tables — [transfer](../data.md#transfer), [transfer_line](../data.md#transfer_line)
- Route — `/admin/stock/035` · read grant `stock.035.read`
- Acceptance check — Two concurrent approvals cannot allocate the same units.
- Codex recommendation — Calculate proposed replenishment from minimum stock, reservations and open requests. Let the source outlet accept fewer units with a reason.

## 036 · Inter-Location Receive

Stock / Stock Receive · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Stock controller · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Source, destination, SKU, requested, sent, received, variance
- Starting tables — [transfer](../data.md#transfer), [transfer_line](../data.md#transfer_line), [stock_event](../data.md#stock_event)
- Route — `/admin/stock/036` · read grant `stock.036.read`
- Acceptance check — Damaged goods enter quarantine and never increase sellable stock.
- Codex recommendation — Scan manifest and destination bin. Split quantities between accepted, damaged and missing with evidence for exceptions.

## 037 · POQ Receive

Stock / Stock Receive · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Stock controller · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Source, destination, SKU, requested, sent, received, variance
- Starting tables — [transfer](../data.md#transfer), [transfer_line](../data.md#transfer_line), [stock_event](../data.md#stock_event)
- Route — `/admin/stock/037` · read grant `stock.037.read`
- Acceptance check — No stock event is possible until the document type is confirmed.
- Codex recommendation — Keep POQ as an unresolved reference term. Prototype a source lookup and expected versus scanned quantities with posting disabled pending clarification.

## 038 · Web Order Consolidation

Stock / Stock Receive · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Stock controller · [Queue](../ui.md#queue)

Age and state filters / selectable rows / selected count / transition review. Show each rejected row.

- Fields or columns — Order, source outlet, destination, reserved, received, shortage
- Starting tables — [sales_order](../data.md#sales_order), [order_line](../data.md#order_line), [reservation](../data.md#reservation), [transfer](../data.md#transfer)
- Route — `/admin/stock/038` · read grant `stock.038.read`
- Acceptance check — An incomplete order requires an explicit split-shipment decision before release.
- Codex recommendation — Group reservations by web order. Show each source parcel, expected lines, received lines and missing pieces.

## 039 · New Supplier

Stock / Supplier · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Stock controller · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Supplier code, name, city, country, email, phone
- Starting tables — [party](../data.md#party)
- Route — `/admin/stock/039` · read grant `stock.039.read`
- Acceptance check — A possible match opens comparison without overwriting a supplier.
- Codex recommendation — Check supplier duplicates using normalized name and registration reference. Store lead time, payment terms and return window.

## 040 · Supplier List

Stock / Supplier · **Page** — Supplier code, name, city, country, email, search, add, export, edit and remove.

**Proposed design** · Stock controller · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Supplier code, name, city, country, contact, status
- Starting tables — [party](../data.md#party)
- Route — `/admin/stock/040` · read grant `stock.040.read`
- Acceptance check — Retain linked purchases when deactivating.

## 041 · Barcode Print

Stock · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Stock controller · [Print](../ui.md#print)

Selection / template / copy count / preview. Require explicit print and distinguish reprints.

- Fields or columns — SKU, barcode, label size, copies
- Starting tables — [sku](../data.md#sku)
- Route — `/admin/stock/041` · read grant `stock.041.read`
- Acceptance check — Scanning the preview value resolves only the intended SKU.
- Codex recommendation — Preview label format, SKU, variant, barcode type and copies by bin. Separate damaged-label reprints.

## 042 · GRN Wise

Stock / Return Note / Supplier Return · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Stock controller · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Supplier, receipt, batch, item, quantity, reason, credit
- Starting tables — [return_note](../data.md#return_note), [return_line](../data.md#return_line), [batch](../data.md#batch)
- Route — `/admin/stock/042` · read grant `stock.042.read`
- Acceptance check — A supplier mismatch blocks submission.
- Codex recommendation — Select a receipt and show each batch with received, previously returned and eligible quantities. Link expected supplier credit.

## 043 · Item Wise

Stock / Return Note / Supplier Return · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Stock controller · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Supplier, receipt, batch, item, quantity, reason, credit
- Starting tables — [return_note](../data.md#return_note), [return_line](../data.md#return_line), [batch](../data.md#batch)
- Route — `/admin/stock/043` · read grant `stock.043.read`
- Acceptance check — The sum of lot allocations must match the requested return.
- Codex recommendation — Search by SKU then allocate the return to eligible lots and their original costs.

## 044 · Invoice Wise

Stock / Return Note / Customer Return · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Stock controller · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Outlet, invoice, item, sold, previously returned, reason, refund
- Starting tables — [return_note](../data.md#return_note), [return_line](../data.md#return_line), [invoice](../data.md#invoice)
- Route — `/admin/stock/044` · read grant `stock.044.read`
- Acceptance check — Returning one discounted item cannot refund its full list price.
- Codex recommendation — Look up the invoice and show net paid by line after discounts, prior credits and original tender.

## 045 · Item Wise

Stock / Return Note / Customer Return · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Stock controller · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Outlet, invoice, item, sold, previously returned, reason, refund
- Starting tables — [return_note](../data.md#return_note), [return_line](../data.md#return_line), [invoice](../data.md#invoice)
- Route — `/admin/stock/045` · read grant `stock.045.read`
- Acceptance check — A barcode alone cannot issue cash.
- Codex recommendation — Scan an item and find eligible original purchases. Route missing receipts to a manager exception queue.

## 046 · Outlet Wise

Stock / Return Note / Customer Return · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Stock controller · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Outlet, invoice, item, sold, previously returned, reason, refund
- Starting tables — [return_note](../data.md#return_note), [return_line](../data.md#return_line), [invoice](../data.md#invoice)
- Route — `/admin/stock/046` · read grant `stock.046.read`
- Acceptance check — A cross-outlet return increases only the receiving location after inspection.
- Codex recommendation — Show selling and receiving outlets with inventory destination, clearing account and approval status.

## 047 · Warehouse

Stock / Stock Location · **Page** — Warehouse and bin views both expose search, modify and remove.

**Proposed design** · Stock controller · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Outlet, warehouse, bin code, name, active
- Starting tables — [warehouse](../data.md#warehouse), [bin](../data.md#bin)
- Route — `/admin/stock/047` · read grant `stock.047.read`
- Acceptance check — Block deactivation while nonzero stock remains.

## 048 · Bin

Stock / Stock Location · **Page** — Warehouse and bin views both expose search, modify and remove.

**Proposed design** · Stock controller · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Outlet, warehouse, bin code, name, active
- Starting tables — [warehouse](../data.md#warehouse), [bin](../data.md#bin)
- Route — `/admin/stock/048` · read grant `stock.048.read`
- Acceptance check — Block deactivation while nonzero stock remains.

## 049 · New Price Tag

Stock / Price Tag · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Stock controller · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Product, price tier, stock level, value, effective date
- Starting tables — [price](../data.md#price), [sku](../data.md#sku)
- Route — `/admin/stock/049` · read grant `stock.049.read`
- Acceptance check — A future sale price cannot be printed as the current shelf price without a dated label.
- Codex recommendation — Preview currency, label dimensions, price tier, effective dates and a sample barcode.

## 050 · Price Tag List

Stock / Price Tag · **Page** — Product, stock quantity and level, sale, wholesale, retail, special and web prices, creation date, search, export, print, edit and remove.

**Proposed design** · Stock controller · [Print](../ui.md#print)

Selection / template / copy count / preview. Require explicit print and distinguish reprints.

- Fields or columns — SKU, channel, retail, wholesale, web, effective date, copies
- Starting tables — [price](../data.md#price), [sku](../data.md#sku)
- Route — `/admin/stock/050` · read grant `stock.050.read`
- Acceptance check — Preview the selected price tier before print.

## 051 · New Stock Take

Stock / Stock Take · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Stock controller · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Bin, cutoff, SKU, counted, expected, discrepancy
- Starting tables — [stock_count](../data.md#stock_count), [count_line](../data.md#count_line)
- Route — `/admin/stock/051` · read grant `stock.051.read`
- Acceptance check — A blank count is never interpreted as zero.
- Codex recommendation — Assign counters by aisle and freeze an as-of snapshot. Offer blind count and separate recount for outliers.

## 052 · Stock Take List

Stock / Stock Take · **Page** — Stock take list has date bounds, item search, export and print.

**Proposed design** · Stock controller · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Count reference, date, bin, status, lines, discrepancy
- Starting tables — [stock_count](../data.md#stock_count), [count_line](../data.md#count_line)
- Route — `/admin/stock/052` · read grant `stock.052.read`
- Acceptance check — Distinguish uncounted from zero and approve variance.

## 053 · Sale Price Adjustment

Stock / Adjustments · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Stock controller · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Batch, SKU, old value, revised value, reason, impact
- Starting tables — [price](../data.md#price), [batch](../data.md#batch), [audit_event](../data.md#audit_event)
- Route — `/admin/stock/053` · read grant `stock.053.read`
- Acceptance check — Existing accepted orders preserve the quoted price.
- Codex recommendation — Compare old and new selling prices by channel. Flag low margins and overlapping campaigns before scheduling.

## 054 · Cost Price Adjustment

Stock / Adjustments · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Stock controller · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Batch, SKU, old value, revised value, reason, impact
- Starting tables — [price](../data.md#price), [batch](../data.md#batch), [audit_event](../data.md#audit_event)
- Route — `/admin/stock/054` · read grant `stock.054.read`
- Acceptance check — No posted sale or closed period is silently rewritten.
- Codex recommendation — Show remaining lot quantity, current valuation, revised unit cost and journal impact. Require finance review.
