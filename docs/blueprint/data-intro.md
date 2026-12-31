# PostgreSQL design and table dictionary

Proposed relational core for a shared database. [Schema](schema.sql) · [Column register](columns.csv). Names below are logical entities. The live database was never inspected.

```mermaid
erDiagram
 tenant ||--o{ outlet : owns
 outlet ||--o{ warehouse : contains
 warehouse ||--o{ bin : contains
 bin ||--o{ stock_event : records
 product ||--o{ sku : offers
 sku ||--o{ stock_event : moves
 purchase_order ||--o{ purchase_line : orders
 purchase_line o|--o{ batch : supplies
 receipt ||--o{ batch : receives
 batch o|--o{ stock_event : traces
 sales_order ||--|{ order_line : contains
 order_line ||--o{ reservation : holds
 order_line ||--o{ shipment_line : fulfills
 shipment ||--o{ shipment_line : packs
 shipment ||--o{ shipment_event : tracks
 sales_order ||--o{ invoice : bills
 invoice ||--o{ payment : collects
 journal ||--|{ posting : balances
 ledger_account ||--o{ posting : classifies
 settlement ||--o{ allocation : applies
```

## Data contracts

- ID is an internal UUID. Tenant-scoped business codes are separate. Composite foreign keys prevent cross-tenant references. A global hostname binds one site. Normalize hosts and verify ownership in a separate routing registry before resolving tenant context.
- Open a transaction with a non-owner role without BYPASSRLS. Resolve membership from a trusted identity service. Bind the verified tenant with transaction-local set_config, then check outlet and action permissions. Never use an unverified request header as the context. The policy trusts the application connection. Do not expose direct SQL access. No application grants are bundled.
- Require the same checks on jobs, reports, file paths, cache keys and webhook consumers. Include tenant in uniqueness and joins. Start each pooled transaction without inherited scope. Index hot tenant/date pairs first and measure query plans with realistic volumes.
- Store UTC instants, bucket by outlet IANA time zone, use half-open intervals. All amounts use exact decimal arithmetic. Default to one currency per organization until an exchange-rate ledger exists. Quantities use the SKU base unit. Disallow fractional pieces where appropriate.
- JSON fields carry validated, versioned data. Examples include size and color options, promotion conditions, presentation blocks, non-secret provider settings and sanitized audit changes. Keep remote credentials in a vault and persist a reference only. Never record password fields, bearer tokens or card details.
- Use immutable stock events and posted entries. Correct them with linked reversals. Archive used master data. Define retention by record class and local obligations before deleting records. Separate contact data from analytics and document any legally required retention.

## Required work beyond the SQL draft

The DDL is a starting model. Add migrations for these requirements before corresponding releases.

|Area|Missing structures and constraints|
|---|---|
|Control plane|Plan versions, subscription history, quota counters, audited support grants, verified domains, role and grant normalization, identity enrollment and revocation|
|Catalog|Category and tag joins, variant uniqueness, bundle components, price period exclusion per channel, voucher movements, tax profiles, serialized units, lot expiry and cost layers|
|Commerce|Cart sessions, checkout attempts, invoice lines with immutable product and tax snapshots, receipt numbering, returns to original tender, exchange linkage, item cost snapshots, reconciliation of reservations and movement sources|
|Stock|Separate staging and transit balances, issue and receive allocations per lot, document line deduplication, count approvals and units of measure|
|Accounting|Shift tender links, period locks, due schedules, reversal links, cheque clearance, attachment references, journal balance trigger and restricted posting procedures|
|Web and customer|Revision publication pointer, media links, consent and loyalty ledgers, funnel events, anonymous identity policy, saved addresses, redirect history and delivery zone rules|
|Reports and system|Quotation, booking, service and job documents, metric views, permission-filtered datasets, approval revisions, notification attempts, exports, scheduled jobs, import rows and API acknowledgements|

Enforce invariants across multiple rows in one transaction. Lock stock keys in sorted order before checking available balances, lock settlements before applying amounts, and reject unbalanced journal posting at commit. RLS alone does not enforce these rules.

## Tables
