# Reports and metric definitions

Proposed calculations for the [72 report pages](pages/reporting.md). Confirm definitions with finance and operations before adopting them. The audit verifies labels, not formulas.

## Reporting grain

|IDs|Base row|Critical join or exclusion|
|---|---|---|
|000–001|Outlet and local business period|Keep accounting posting date separate from order creation date.|
|078–094|Issued invoice line unless tender or shipment is selected|Use payment rows for payment totals and shipment lines for dispatch. Snapshot cost and category at sale.|
|095–098|One quotation, sales order, job or service bill|Keep document families separate. A quotation is never recognized revenue.|
|099–108|Movement, count or price-change line|Group by SKU, lot and location before summary. Use an as-of cutoff.|
|109–114|PO line and allocated receipt batch|Preaggregate receipts before joining order quantity. Free issues affect units and average cost.|
|115–119|Shift or shipped order line|Allocate charges once. Deduplicate carrier events by external ID.|
|120–135|Settlement allocation or ledger posting|Filter by posting date. Keep unallocated amounts as separate rows.|
|136–145|Accepted return line or cancellation event|Exclude declined requests. Reverse voided entries once.|
|146–149|Approved logical dataset|Apply grants at query time, including for saved dashboards.|

## Measures

|Measure|Proposed calculation|Boundary case|
|---|---|---|
|Gross merchandise sales|Sum quantity × price before discounts, excluding tax and delivery|Exclude cancelled and draft invoices|
|Net merchandise sales|Gross − allocated discounts − accepted merchandise credits|Recognize returns on credit date. Do not subtract refunded tender again.|
|Gross profit|Net merchandise sales − net recognized cost of goods sold|Flag missing costs. Reverse cost only according to disposition.|
|Net income|Posted revenue less posted contra revenue, costs and expenses|Use account classification and posting period|
|Average order value|Net merchandise sales / distinct invoiced orders in the defined cohort|Use the same sale cohort for credits and denominator. Display unavailable when denominator is zero.|
|Channel share|Channel net / total net for the same filters|Flag nonpositive total and show raw values|
|Available units|Sellable units − active holds − safety stock|Keep physical, reserved, staging and transit distinct|
|Sell-through|Net sold units attributable to receipt / accepted receipt units|Transfers are not sales. Without attribution show only stock movement.|
|Overdue orders|Open queue entries where observation time − last state entry exceeds configured SLA|Show age per stage. Exclude cancelled orders.|
|Sales order conversion|Distinct invoiced orders / created orders in a creation cohort|Track finalized count separately|
|Web conversion|Eligible sessions with a completed purchase / eligible sessions|Define consent, bot exclusions and attribution window. Page views are a separate count.|
|Checkout abandonment|Sessions starting checkout without purchase / checkout starts by distinct session|Allow a completion window before finalizing|
|Aging|Maximum of zero and as-of date less due date|Proposed buckets current, 1–30, 31–60, 61–90, 91+ days|
|Payout gap|Paid out − (gross − fees − commission − refunds ± adjustments)|Show unmatched references separately|
|Cash variance|Counted cash − expected cash|Do not offset a cash shortage with a card surplus|

### Worked reconciliation

One order has two lines at 60 and 40, a 10 order-level discount and two payments of 50 and 40. Allocate 6 and 4 to the lines. Gross is 100, net is 90, collected is 90, invoice count is one. Joining both payment rows to both sale lines before aggregation doubles revenue. A later full return of the second line issues a 36 credit. Lifetime order net becomes 54. A 36 cash refund clears the credit without reducing sales again.

### Report delivery contract

Persist scope, currency, filters, data cutoff, row count, requester and metric version for each run. Use distinct permissions for margin, customer contact, financial detail and export. Suppress unsupported measures instead of substituting zero. Reconcile totals against the same time window using synthetic partial receipts, returns, split tenders and multi-parcel orders.
