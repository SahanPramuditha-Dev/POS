# Proposed additions to the merchant portal

[Research and attribution](../research.md) · [Channel workflows](../channels.md) · [Handbook](../README.md)

These are new Codex proposals. P1 is the first channel pilot, P2 follows operational validation, P3 requires further domain research. The tables shown are existing dependencies. Additional storage is described in the channel guide.

## X01 · Order import center

P1 · Customer service · [Import](../ui.md#import) · [Open specification](../index.html#X01)

Accept a CSV or authorized channel feed. Map source columns and group lines by order. Show new, unchanged, conflicting and rejected groups.

- Fields — Source, external order ID, date, outlet, currency, lines, errors
- Existing data dependencies — command_log sales_order order_line
- Related audit IDs — 198 069 070
- Acceptance — Replaying a file creates no duplicate orders or reservations.

## X02 · Order matching and exceptions

P1 · Customer service · [Queue](../ui.md#queue) · [Open specification](../index.html#X02)

Compare source values with current prices and SKU aliases. Resolve ambiguous matches, preserve the original data and revalidate the entire order.

- Fields — Source row, proposed SKU, variant, quantity, contact match, price gap, resolution
- Existing data dependencies — sku sales_order party
- Related audit IDs — 017 031 070
- Acceptance — One invalid line blocks the whole order but allows unrelated valid orders through.

## X03 · WhatsApp team inbox

P1 · Customer service · [Queue](../ui.md#queue) · [Open specification](../index.html#X03)

Assign conversations, distinguish private notes from customer replies and preview the recipient before sending. Capture provider delivery outcomes.

- Fields — Channel, contact mask, assignee, unread count, linked order, last activity
- Existing data dependencies — integration party notification
- Related audit IDs — 150 194 209
- Acceptance — Concurrent agents see ownership changes and private notes never enter the send queue.

## X04 · WhatsApp order capture

P1 · Customer service · [Entry](../ui.md#entry) · [Open specification](../index.html#X04)

Convert selected messages into a reviewable draft. Highlight uncertain quantities, missing details and changed prices before presenting a confirmation summary.

- Fields — Message reference, product match, size, color, quantity, price, address, confidence
- Existing data dependencies — sales_order order_line sku
- Related audit IDs — 069 070 150
- Acceptance — Text or a forwarded post alone never issues an invoice or reduces stock.

## X05 · WhatsApp stock lookup and alerts

P1 · Stock controller · [List](../ui.md#list) · [Open specification](../index.html#X05)

Allow authenticated staff to query availability and opt into low-stock alerts. Customer replies show public availability only.

- Fields — SKU, variant, authorized outlet, available, threshold, timestamp, audience
- Existing data dependencies — stock_event reservation notification
- Related audit IDs — 031 033 194
- Acceptance — Unknown senders cannot access internal stock levels or supplier cost.

## X06 · WhatsApp stock requests

P2 · Stock controller · [Queue](../ui.md#queue) · [Open specification](../index.html#X06)

Turn a staff message into a proposed transfer or count review. Require signed-in confirmation and independent approval in the admin app.

- Fields — Request type, SKU, location, delta, reason, requester, expiry, decision
- Existing data dependencies — approval stock_event transfer
- Related audit IDs — 034 035 051 208
- Acceptance — Duplicate messages or stale approvals produce no additional movement.

## X07 · Message templates and consent

P1 · Web editor · [Studio](../ui.md#studio) · [Open specification](../index.html#X07)

Preview order confirmations, dispatch updates and stock alerts. Separate transactional and promotional preferences. Recheck current eligibility on dispatch.

- Fields — Channel, locale, purpose, variables, consent source, status, sample
- Existing data dependencies — preference notification outbox
- Related audit IDs — 194 209 210 211
- Acceptance — Opt-out cancels queued promotional sends without erasing the audit record.

## X08 · Social post to product mapping

P2 · Merchandiser · [List](../ui.md#list) · [Open specification](../index.html#X08)

Map a shared link or campaign code to sellable variants. Show availability and require explicit selection when the post includes multiple items.

- Fields — Post reference, source, campaign, SKU, variant, valid dates, visibility
- Existing data dependencies — mapping sku collection
- Related audit IDs — 003 013 023 204
- Acceptance — A deleted post or expired campaign cannot silently substitute an item.

## X09 · Warehouse routing and split orders

P2 · Dispatcher · [Queue](../ui.md#queue) · [Open specification](../index.html#X09)

Compare single and split fulfillment against availability, delivery zone and cutoffs. Explain the choice and keep overrides auditable.

- Fields — Order, eligible sites, coverage, parcels, cost, promised date, override
- Existing data dependencies — warehouse reservation shipment
- Related audit IDs — 038 059 061
- Acceptance — Splitting a line across outlets never reserves more than the requested units.

## X10 · Replenishment recommendations

P2 · Stock controller · [Board](../ui.md#board) · [Open specification](../index.html#X10)

Estimate demand over lead time and flag stockout risks. Explain missing history and allow reviewed PO drafts only.

- Fields — SKU, sales velocity, lead time, safety units, inbound, suggested quantity
- Existing data dependencies — stock_event purchase_line reservation
- Related audit IDs — 028 031 093
- Acceptance — Confirmed inbound supply reduces suggested order quantity exactly once.

## X11 · CRM leads and follow-ups

P2 · Customer service · [Queue](../ui.md#queue) · [Open specification](../index.html#X11)

Convert an inquiry to a follow-up task and link the resulting order without duplicating customer profiles.

- Fields — Lead, source, owner, stage, next task, consent, linked order
- Existing data dependencies — party staff notification
- Related audit IDs — 150 155 211
- Acceptance — A closed lead stops reminders and preserves conversion history.

## X12 · Loyalty and reward ledger

P2 · Customer service · [List](../ui.md#list) · [Open specification](../index.html#X12)

Show a chronological ledger with reversal links, point expiry and import provenance.

- Fields — Customer, event, source, earned, redeemed, expired, balance
- Existing data dependencies — party voucher invoice
- Related audit IDs — 016 086 153
- Acceptance — Returning qualifying items reverses only the points actually awarded.

## X13 · Promotion simulator

P2 · Merchandiser · [Studio](../ui.md#studio) · [Open specification](../index.html#X13)

Compare rules with synthetic baskets and show why each offer qualifies. Recalculate after changing payment method.

- Fields — Basket, channel, gateway, eligibility, stacking, savings, expected margin
- Existing data dependencies — promotion price payment
- Related audit IDs — 024 085 195
- Acceptance — Preview creates no vouchers and cannot consume redemption limits.

## X14 · AI catalog draft review

P3 · Merchandiser · [Studio](../ui.md#studio) · [Open specification](../index.html#X14)

Draft titles and descriptions from approved inputs. Highlight unsupported claims and show an explicit approval diff.

- Fields — Source images, supplied facts, proposed copy, missing attributes, reviewer
- Existing data dependencies — product sku media_asset
- Related audit IDs — 002 014 015
- Acceptance — Generated content cannot change price, stock or live visibility.

## X15 · Quotation and conversion desk

P2 · Customer service · [Entry](../ui.md#entry) · [Open specification](../index.html#X15)

Version quotes and reprice expired offers. Convert the accepted revision into an order once.

- Fields — Quote, revision, customer, valid until, items, total, converted order
- Existing data dependencies — sales_order price party
- Related audit IDs — 095 096 070
- Acceptance — Unaccepted quotes never count as revenue.

## X16 · Service jobs and warranty

P3 · Customer service · [Queue](../ui.md#queue) · [Open specification](../index.html#X16)

Record device custody, repair estimate, authorization and parts issued. Track booking cancellations independently.

- Fields — Job, serial, warranty, intake condition, technician, parts, approval, collection
- Existing data dependencies — party sku staff
- Related audit IDs — 097 098 144
- Acceptance — A refused estimate cannot become a billable repair.

## X17 · Production and batch yield

P3 · Stock controller · [Entry](../ui.md#entry) · [Open specification](../index.html#X17)

Consume ingredient lots and record finished batches with traceability, waste and yield variance.

- Fields — Recipe revision, input lots, target, actual yield, waste, expiry, unit cost
- Existing data dependencies — cost_sheet batch stock_event
- Related audit IDs — 029 183 184 185
- Acceptance — A failed batch posting rolls back both consumption and output.

## X18 · Channel sync recovery

P1 · Tenant administrator · [Queue](../ui.md#queue) · [Open specification](../index.html#X18)

Inspect failed order imports, product syncs and message deliveries. Compare source versions before replaying a specific operation.

- Fields — Provider, resource, event ID, version, attempt, error, next retry
- Existing data dependencies — integration mapping outbox command_log
- Related audit IDs — 201 204 205 207
- Acceptance — Replaying an older event cannot overwrite a more recent acknowledged version.

## X19 · Booking and deposit calendar

P3 · Customer service · [Entry](../ui.md#entry) · [Open specification](../index.html#X19)

Reserve a time slot, apply a deposit to the final invoice and separately authorize any cancellation refund.

- Fields — Booking, resource, time slot, deposit, cancellation policy, refund status
- Existing data dependencies — party staff settlement
- Related audit IDs — 144 145 170
- Acceptance — Concurrent reservations cannot occupy the same exclusive slot.

## X20 · Cash on delivery exceptions

P2 · Accountant · [Reconcile](../ui.md#reconcile) · [Open specification](../index.html#X20)

Match remittances to delivered shipments and investigate missing, partial or duplicate collections.

- Fields — Waybill, expected collection, courier fee, amount received, shortfall, owner
- Existing data dependencies — shipment settlement allocation
- Related audit IDs — 062 063 174 181
- Acceptance — Delivery alone never marks a COD invoice paid.
