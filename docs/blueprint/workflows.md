# Business workflows and controls

Proposed states and controls. Visible queue names informed these flows. The reference did not verify background processing, stock policy or accounting entries.

## 1. Product to published listing

A merchandiser creates a master item, then one sellable SKU per unique option set. Example TEE with navy/medium and navy/large gives two inventory keys. Prices are scoped by outlet, channel and effective period. A collection groups products, while a section ranks only eligible items. Attach media and size guide, preview the site revision, then request publication. Reject missing public price, broken images, overlapping active prices or incomplete required options. Archive keeps past document snapshots. Publish by swapping an approved version pointer and invalidating only the matching site's cache.

## 2. Purchase to shelf

```text
Draft PO -> Approved -> Partially received -> Received -> Closed
                      -> Cancel remaining with reason
Receipt draft -> Checked -> Posted to staging -> Put away
```

Lock purchase lines in deterministic order. Compare ordered, previously accepted, damaged, rejected and free units. Block excess unless an authorized tolerance exists. Post accepted lots once. Put-away transfers from staging to a sellable bin. Supplier returns reference a received batch and cannot exceed eligible on-hand stock. Reverse posted errors with a compensating document and retain original cost history.

Example order 20, accepted 12, rejected 2, put away 10. Open PO remains 8 pending replacement or short-close. Sellable stock increases by 10, staging holds 2, rejected units never become available.

## 3. Stock, transfers and counts

- Physical balance equals sum of posted signed events per tenant, SKU, batch and bin. Available equals sellable balance less active reservations and safety quantity. Do not subtract items already in non-sellable bins twice.
- Transfer request → approved → dispatched → partially received → received or discrepancy review. Dispatch 10 by moving 10 into transit. Receive 7 by moving 7 to destination. Three remain in transit until resolved. Origin plus transit plus destination is conserved.
- A count stores a cutoff and blind quantities. Resolve concurrent movement using events after cutoff or freeze that bin. A second reviewer approves variance. Post only the difference with a unique count-line key.
- Selling price changes affect future quotes. Cost corrections require a valuation adjustment. Never rewrite the cost used by a posted sale.

## 4. POS and web checkout

```mermaid
sequenceDiagram
 participant C as Till or storefront
 participant O as Orders
 participant I as Inventory
 participant P as Provider
 C->>O: Submit priced cart and request key
 O->>I: Lock and reserve available units
 I-->>O: Reservation and expiry
 O-->>C: Order and payment attempt
 C->>P: Confirm hosted payment
 P->>O: Verified result with event ID
 O->>O: Deduplicate and issue invoice once
 O-->>C: Confirmed or pending
 O->>I: Consume on handover or dispatch
```

Separate order, tender and fulfillment status. A held cart does not create an invoice. Reserve at checkout with an explicit expiry. Counter handover consumes stock immediately. Web dispatch consumes the matching reserved units. An unpaid cancellation releases the hold. A provider timeout stays pending until reconciliation. If payment succeeds after expiry, recheck inventory and route shortages to review or refund. COD stays unpaid until collection confirmation. Never trust totals from the browser.

## 5. Fulfillment

|Current|Event and guard|Result|
|---|---|---|
|Confirmed|Allocate eligible warehouse lines|Ready to pick|
|Ready to pick|Scan expected units and trolley|Ready to pack|
|Ready to pack|Verify invoice and quantities|Packed, ready to dispatch|
|Packed|Attach carrier reference and confirm handover|Dispatched, consume reservation once|
|Dispatched|Verified carrier delivery|Delivered|
|Dispatched or delivered|Return authorized and physically received|Returned, quarantine stock|
|Returned|Inspection passed and reship approved|New shipment linked to previous one|
|Before dispatch|Authorized cancellation|Release remaining reservation and resolve tender|

For partial shipments use line quantities. Never mark the order delivered while any required parcel remains open. Record status-entry timestamps and show a warning over 72 hours for waiting queues. Treat the threshold as configurable. Duplicate or out-of-order carrier events are retained for reconciliation without regressing status.

## 6. Returns and exchanges

Verify order ownership, sale line, allowed period, quantity and original paid amount. Lock previous return allocations. A refund affects money, an accepted return affects stock, and an exchange links a return to a new sale. These can happen at different times. Issue a credit once per accepted line and refund via original method where available. A damaged item goes to quarantine. A voucher redemption requires a locked balance, validity check and unique movement. Cross-outlet returns need an explicit settlement policy.

## 7. Shift close and finance

Opening float + cash sales + cash in − cash refunds − withdrawals = expected drawer cash. Exclude card and unpaid COD. Count by tender and record actual minus expected. A supervisor resolves discrepancies before close. Example float 100, cash sales 80, withdrawal 20, refund 10 gives expected 150. A count of 147 produces a shortage of 3.

Proposed posting examples exclude taxes and fees. Finance must approve jurisdiction-specific posting and tax rules before launch.

|Event|Debit|Credit|
|---|---|---|
|Receipt on account|Inventory|Supplier payable|
|Cash sale|Till cash|Sales|
|Stock consumed|Cost of sales|Inventory|
|Supplier payment|Supplier payable|Bank|
|Customer advance|Bank|Customer advances liability|
|Marketplace payout|Bank plus commission expense|Marketplace receivable|

Enforce balanced journals per currency, closed periods and independent approvals. Keep unapplied amounts explicit. Allocate 70 of a 100 receipt and show 30 unapplied. Reverse posted entries by reference. Keep settlement and cash events separate to prevent double recognition.

## 8. Integration and messaging

Write domain events to an outbox inside the same transaction as the state change. A worker retries transient failures using a stable provider key. Mark permanent errors for review. Reconcile remote SKU, price and availability before publication. Store provider order IDs separately from local invoice numbers. Unmatched payouts remain exceptions. Notification jobs recheck consent and recipient status at dispatch. Do not replay an audit payload as a command.

## 9. Approval lifecycle

Request → pending → approved, declined, expired or withdrawn. Store the target version and scope. A change to price, recipient, amount or scope invalidates approval. Recheck permissions and object state when executing the approved request. Record decision and execution as separate audit events.
