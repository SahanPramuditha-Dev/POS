# Implementation contracts

This is a proposed modular backend. Browser routes in the register are stable planning IDs. API routes below describe domain resources rather than one API per screen.

## Boundaries and authorization

|Role|Default scope|Explicit restrictions|
|---|---|---|
|Platform operator|Organizations, packages, sites and operations|No merchant ledger, customer export or standing impersonation|
|Tenant owner|Assigned organization, outlet administration, delegation|Cannot override platform caps or approve own exception|
|Cashier|Own shift, customer lookup, sale and permitted return requests|No cost visibility, permission edits or unrestricted refunds|
|Stock controller|Assigned warehouses, receipts, counts and transfers|No approval of own variance or accounting close|
|Dispatcher|Assigned queues, packing and courier references|Only shipping contact data, no purchase cost|
|Web editor|Draft catalog content, assets, articles and preview|Publish grant separate from editing|
|Accountant|Authorized ledgers, settlement and reconciliation|Posting, reversal and period close are distinct grants|
|Analyst|Approved datasets, masked and aggregated by default|Exports and personal detail require separate grants|
|Shopper|Published site and own records|No merchant APIs|

Read grants in the register map a page to allowed queries. Model commands independently, e.g. stock.receive, stock.variance.approve, sale.refund, shift.close, site.publish and report.export. Require a fresh decision on the server. Derived grants must never be broader than the underlying data access.

## API conventions

Use /v1, authenticated context, ISO timestamps and decimal strings. Resolve public tenant by verified host. For merchant requests verify outlet scope against membership. Require an Idempotency-Key on commands and If-Match for versioned edits. Bind replay records to actor, operation, tenant and request digest. Same key and body returns original result. Same key with different body returns 409.

|Method and path|Input|Result and rule|
|---|---|---|
|GET /me/context|Session|Authorized outlets, effective modules, grants and limits|
|POST /control/organizations|Slug, owner reference, plan version, preset|Draft organization and provisioning job|
|PATCH /control/organizations/{id}/features|Feature, source, expiry, version|Effective diff and audit event|
|GET /products|Query, category, status, cursor|Permitted SKU summaries and next cursor|
|POST /products|Code, title, option matrix|Master and unique variants in one transaction|
|POST /receipts/{id}/post|Expected version and accepted quantities|Staging events or complete rollback|
|GET /stock/availability|Outlet, SKU, requested quantity|Available units and observation time|
|POST /transfers/{id}/receive|Line IDs, quantities and destination bins|Partial or complete receipt with discrepancy list|
|POST /orders|Channel, outlet, item IDs and quantities, quote version|Server totals, reservation expiry and order reference|
|POST /orders/{id}/payment-attempts|Method, amount, provider token reference|Pending or confirmed attempt|
|POST /hooks/{provider}|Verified signature, timestamp, unique remote event|Acknowledge durable receipt and deduplicate|
|POST /shipments/{id}/transitions|Prior version, desired state and scan references|Updated state and immutable shipment event|
|POST /returns|Invoice line, quantity, reason and requested remedy|Review request with refundable ceiling|
|POST /shifts/{id}/counts|Tender amounts and reason|Variance and approval status|
|POST /settlements/{id}/allocations|Target references and decimal amounts|Unapplied amount and balanced entries|
|POST /reports/{key}/runs|Period, outlet IDs, grouping, selected columns|Snapshot ID and rows or 202 job ID|
|POST /sites/{id}/publications|Approved revision and current version|New live pointer and scoped cache event|
|GET /public/products/{slug}|Validated site context|Public fields and availability only|

Example request for a synthetic order

```json
{"channel":"web","outlet":"demo-west","quoteVersion":"q7","items":[{"sku":"TEE-NAVY-M","quantity":"2"}]}
```

Example conflict response

```json
{"code":"INSUFFICIENT_STOCK","field":"items[0].quantity","available":"1","retryable":false,"traceId":"example-17"}
```

Use 401 for expired authentication, 403 for denied operations, 404 for resources outside visibility, 409 for conflicts, 422 for validation and 429 for rate limits. On ambiguous 5xx responses check command status before resubmitting. Never log secrets or full customer payloads.

## Operations

- Separate environments and synthetic fixtures. Use versioned expand/backfill/contract migrations, prove rollback with a restored snapshot and run permission regression tests on every release.
- Keep encrypted backups and point-in-time recovery. Proposed pilot targets are 15 minutes of maximum data loss and four hours to restore. Test restores before onboarding and quarterly. Document customer-specific contractual targets separately.
- Observe queue age, payment uncertainty, negative availability, unresolved payouts, report latency, authorization denials and publication errors. Link requests, jobs and events using a correlation ID. Keep tenant names and raw records out of shared telemetry.
- Restrict integrations to approved endpoints. Verify provider signatures and timestamps. Keep per-tenant secrets outside application logs. Run uploads through size, format and content validation before preview. Serve private assets using expiring access.
- Treat generated reports as untrusted query plans. Allowlist fields and aggregates, bind parameters, enforce scope, query cost, time and row limits. Do not execute AI-generated SQL or expose raw connection credentials.
- Offline pilot policy allows cached catalog viewing and local drafts only. Revalidate price, stock and permissions after reconnect. Offline payments and fiscal receipts require separately approved reconciliation rules.
