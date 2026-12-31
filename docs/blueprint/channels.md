# Order imports, WhatsApp and inventory

[Research limits](research.md) · [New screens](pages/extensions.md) · [Original workflow rules](workflows.md)

Proposed Codex implementation. Start with reviewable drafts. Do not assume access to arbitrary WhatsApp posts, status feeds or personal conversations. Confirm provider support and authorized account capabilities before connecting a channel.

## Order intake · X01–X02

Accept a merchant-uploaded CSV first. Introduce provider feeds through the same staging path. Separate historical migration from new live orders. Historical records are read-only and cannot trigger stock allocation, new invoices, payments, customer messages or duplicate revenue reporting.

Synthetic file with two lines in a single order

```csv
source,order_ref,line_ref,outlet,sku,qty,unit_price,currency,customer_ref,placed_at
shop,D-41,1,A,TEE-NAVY-M,2,900.00,LKR,C-7,2026-06-04T10:00:00+05:30
shop,D-41,2,A,CAP-BLK,1,500.00,LKR,C-7,2026-06-04T10:00:00+05:30
```

```text
Import orders      New orders / Historical       Outlet A
File > Mapping > Review > Commit > Results
Source order   Lines   Product match    Total       Outcome
D-41               2   1 unresolved     LKR 2,300   Review
Source SKU         Candidate        Current price   Difference
CAP-BLK            Choose item        —              —
Cancel             Save mapping             Validate again
```

1. Require source, external order and line identifiers, destination outlet, item, quantity, price and currency. Validate local date and timezone. Require delivery details only for shipped orders. Treat customer references as source-scoped.
2. Validate file type, size, expected headers, decimals, units and allowed outlet. Report row and field for errors. Never interpret uploaded cells as executable instructions.
3. Match exact external IDs or approved aliases first. Suggest uncertain matches for review. Reject inconsistent customer, currency or outlet values under one order. An imported paid flag is a reconciliation claim, never a payment capture instruction.
4. Group by tenant, connection and external order reference. Compare a canonical payload digest. Same reference and digest returns the original result. A changed digest requires a visible diff and conflict resolution.
5. Show valid, duplicate, changed and invalid order counts, rejected lines and proposed stock impact. Bind confirmation to the reviewed version. Recheck permissions, current prices and inventory inside each order transaction. Roll back all lines in a failed order.
6. Link accepted drafts to the existing sales queue. Confirm via the normal order workflow. Cancel unconfirmed imports by reference, reverse posted business effects with linked documents. Never delete a posted batch.

**Pilot check** — The sample totals 2,300 before charges. With an unknown cap, neither line enters the order queue. Once resolved, one draft appears. Replaying the same file leaves one draft and unchanged on-hand stock.

## Conversations and replies · X03–X04 and X07–X08

```text
Team inbox           Conversation                    Order draft
Unassigned  4        Customer asks for navy tee       TEE / Navy
Mine        2        Size M, two units               M × 2
Waiting     1        [Private note] [Reply]          Price from catalog
                     Recipient / channel preview      Missing address
                     Review reply                    Request details
```

Distinguish a manually attributed WhatsApp sale, a shared product link, an authorized inbound chat and an attached order file. Keep original channel and campaign attribution even when staff finish checkout at a till. A link resolves to a product or collection, never directly to a transaction. An unavailable post can be replaced by manual SKU selection with a recorded reason.

Inbound event → verify provider and tenant → deduplicate → assign thread → select messages → suggest line items → resolve missing options → staff review → customer confirmation where required → standard checkout. An edited message invalidates the current review version. Do not infer payment from screenshots. If automation cannot resolve the language, units or negative wording, route to a person.

Outbound replies must show recipient, rendered text, language, purpose, attachments and channel before explicit send. Record queued, provider accepted, delivered, read if available, and failed as distinct states. Check current consent, channel rules and template eligibility at send time. Never fall back to another channel without permission. Require a separate grant for campaigns. Preserve a private note as a distinct record type that cannot be sent to a provider.

## Stock from messaging · X05–X06

|Example intent|Permitted result|Forbidden shortcut|
|---|---|---|
|Shopper asks if navy M is available|Public stock band and link to current product|Exact internal balances, cost or unlisted stock|
|Verified employee asks for outlet A availability|Scoped on-hand, reserved, available and as-of time|Other outlets without a grant|
|Manager subscribes to low stock|One alert per threshold crossing, with cooldown and recovery|Repeated alerts for every sale under the threshold|
|Staff reports two damaged items|Draft inspection request with SKU, bin, reason and proposed movement|Automatic write based solely on a phone number or message|
|Shopper replies to an offer post|Open a draft for the identified product and ask for missing options|Decrementing inventory for a reply or reaction|

A chat identity is not sufficient for privileged operations. Bind staff through an authenticated session. Require a short-lived review link, current outlet membership, stock snapshot, explicit action and separate reviewer for adjustments. Revalidate stock version before posting. Duplicate callbacks must resolve to the same request. Log the movement reference and notify only the permitted recipient.

Example with 12 sellable units and five reserved gives seven available. A request for two damaged units leaves seven available while pending. After inspection and a confirmed transfer to quarantine, ten are sellable and five available. Replaying the request leaves five available.

## Additional storage proposals

These are design extensions, excluded from the 64-table SQL draft. Use tenant-scoped keys and isolation for every relation. Store message bodies separately from audit logs with restricted access and an explicit retention policy.

|Proposed relation|Core fields|Invariant|
|---|---|---|
|import_batch|connection, mode, file digest, schema version, owner, status, counts|Preview version must match commit|
|import_order|batch, external order, digest, conflict, local order|Only one accepted mapping per tenant, connection and external order|
|import_line|order group, row number, external line, source SKU, resolved SKU, qty, errors|External line unique in group|
|channel_thread|connection, remote thread, party, agent, state, version|One active assignment per thread|
|channel_message|thread, provider ID, direction, visibility, body reference, state, timestamp|Provider ID unique per connection when present|
|message_event|message, external event, event type, time|Deduplicate callbacks and retain event history|
|channel_consent|party, channel, purpose, status, evidence, time|Check latest effective preference at send|
|post_mapping|connection, post reference, campaign, SKU or collection, validity|Validate item eligibility at order time|
|stock_request|message, actor, outlet, SKU, bin, delta, reason, version, approval, stock event|At most one posted effect per approved request|
|alert_subscription|user, outlet, SKU, threshold, last state, cooldown|Recheck current role before delivery|

## Service and test contracts

|Proposed operation|Permission|Expected outcome|
|---|---|---|
|POST /v1/order-imports/preview|orders.import.preview|Staging reference, conflicts and projected totals only|
|POST /v1/order-imports/{id}/commit|orders.import.commit|One result per group with idempotent replay|
|POST /v1/threads/{id}/order-drafts|orders.capture|Draft with source references and unresolved fields|
|POST /v1/threads/{id}/replies|messages.send|Outbox ID after recipient and consent checks|
|GET /v1/stock/availability|stock.read|Scoped snapshot and timestamp|
|POST /v1/stock-requests|stock.request|Pending proposal with expiry|
|POST /v1/stock-requests/{id}/approve|stock.approve|One movement or a stale-version conflict|

Pilot gates include duplicate files, edited messages, invalid webhook signatures, opt-out during queueing, two agents replying simultaneously, stock changed after preview, lost provider acknowledgements and cross-tenant references. Use synthetic fixtures only. Track draft correction rate, duplicate prevention, message failure rate, unresolved exceptions and time from intake to confirmation.
