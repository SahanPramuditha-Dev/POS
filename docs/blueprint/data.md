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


### tenant

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|slug|text|yes||Unique globally|
|name|text|yes||name|
|currency|text|yes||currency|
|timezone|text|yes||timezone|
|status|text|yes||status|

### outlet

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|tenant_code|text|yes||Unique in tenant|
|name|text|yes||name|
|timezone|text|yes||timezone|
|status|text|yes||status|

### membership

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|outlet|uuid|yes|outlet|Scoped FK|
|identity_ref|text|yes||identity ref|
|role_name|text|yes||role name|
|capabilities|jsonb|yes||capabilities|
|status|text|yes||status|

### entitlement

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|feature|text|yes||Unique in tenant|
|source|text|yes||source|
|effective_from|timestamptz|yes||effective from|
|effective_until|timestamptz|no||effective until|
|limits|jsonb|yes||limits|
|enabled|boolean|yes||enabled|

### audit_event

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|actor_ref|text|yes||actor ref|
|outlet|uuid|no|outlet|Scoped FK|
|action|text|yes||action|
|subject|text|yes||subject|
|snapshot|jsonb|yes||snapshot|
|occurred_at|timestamptz|yes||occurred at|

### party

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|kind|text|yes||kind|
|code|text|yes||Unique in tenant|
|name|text|yes||name|
|email|text|no||email|
|phone|text|no||phone|
|address|jsonb|yes||address|
|status|text|yes||status|

### staff

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|party|uuid|yes|party|Scoped FK|
|outlet|uuid|yes|outlet|Scoped FK|
|designation|text|yes||designation|
|status|text|yes||status|

### roster

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|staff|uuid|yes|staff|Scoped FK|
|starts_at|timestamptz|yes||starts at|
|ends_at|timestamptz|yes||ends at|

### product

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|code|text|yes||Unique in tenant|
|title|text|yes||title|
|brand|text|no||brand|
|category_path|text|yes||category path|
|status|text|yes||status|
|attributes|jsonb|yes||attributes|

### sku

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|product|uuid|yes|product|Scoped FK|
|code|text|yes||Unique in tenant|
|barcode|text|no||barcode|
|options|jsonb|yes||options|
|unit|text|yes||unit|

### price

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|sku|uuid|yes|sku|Scoped FK|
|outlet|uuid|yes|outlet|Scoped FK|
|channel|text|yes||channel|
|amount|numeric(19,4)|yes||amount|
|starts_at|timestamptz|yes||starts at|
|ends_at|timestamptz|no||ends at|

### promotion

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|code|text|yes||Unique in tenant|
|rules|jsonb|yes||rules|
|starts_at|timestamptz|yes||starts at|
|ends_at|timestamptz|yes||ends at|
|status|text|yes||status|

### voucher

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|code_ref|text|yes||Unique in tenant|
|initial_amount|numeric(19,4)|yes||initial amount|
|remaining|numeric(19,4)|yes||remaining|
|expires_at|timestamptz|yes||expires at|
|status|text|yes||status|

### collection

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|handle|text|yes||Unique in tenant|
|title|text|yes||title|
|parent|uuid|no|collection|Scoped FK|
|rules|jsonb|yes||rules|

### collection_item

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|collection|uuid|yes|collection|Scoped FK|
|product|uuid|yes|product|Scoped FK|
|position|integer|yes||position|

### site

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|hostname|text|yes||Unique globally|
|theme|jsonb|yes||theme|
|status|text|yes||status|

### media_asset

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|storage_key|text|yes||Unique in tenant|
|mime_type|text|yes||mime type|
|alt_text|text|yes||alt text|
|status|text|yes||status|

### content_revision

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|site|uuid|yes|site|Scoped FK|
|path|text|yes||path|
|revision|integer|yes||revision|
|body|jsonb|yes||body|
|status|text|yes||status|

### merchandising

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|site|uuid|yes|site|Scoped FK|
|product|uuid|yes|product|Scoped FK|
|section|text|yes||section|
|position|integer|yes||position|

### size_guide

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|title|text|yes||title|
|measurements|jsonb|yes||measurements|

### product_guide

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|product|uuid|yes|product|Scoped FK|
|guide|uuid|yes|size_guide|Scoped FK|

### warehouse

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|outlet|uuid|yes|outlet|Scoped FK|
|code|text|yes||Unique in tenant|
|name|text|yes||name|

### bin

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|warehouse|uuid|yes|warehouse|Scoped FK|
|code|text|yes||Unique in tenant|
|name|text|yes||name|

### purchase_order

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|supplier|uuid|yes|party|Scoped FK|
|warehouse|uuid|yes|warehouse|Scoped FK|
|number|text|yes||Unique in tenant|
|status|text|yes||status|
|ordered_at|timestamptz|yes||ordered at|

### purchase_line

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|purchase|uuid|yes|purchase_order|Scoped FK|
|sku|uuid|yes|sku|Scoped FK|
|qty|numeric(18,4)|yes||qty|
|unit_cost|numeric(19,4)|yes||unit cost|

### receipt

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|supplier|uuid|yes|party|Scoped FK|
|warehouse|uuid|yes|warehouse|Scoped FK|
|number|text|yes||Unique in tenant|
|invoice_ref|text|yes||invoice ref|
|status|text|yes||status|
|received_at|timestamptz|yes||received at|

### batch

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|receipt|uuid|yes|receipt|Scoped FK|
|purchase_line|uuid|no|purchase_line|Scoped FK|
|sku|uuid|yes|sku|Scoped FK|
|qty|numeric(18,4)|yes||qty|
|unit_cost|numeric(19,4)|yes||unit cost|
|expiry|date|no||expiry|

### stock_event

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|bin|uuid|yes|bin|Scoped FK|
|sku|uuid|yes|sku|Scoped FK|
|batch|uuid|no|batch|Scoped FK|
|delta|numeric(18,4)|yes||delta|
|reason|text|yes||reason|
|document_ref|text|yes||document ref|
|occurred_at|timestamptz|yes||occurred at|

### transfer

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|origin|uuid|yes|bin|Scoped FK|
|destination|uuid|yes|bin|Scoped FK|
|status|text|yes||status|
|number|text|yes||Unique in tenant|

### transfer_line

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|transfer|uuid|yes|transfer|Scoped FK|
|sku|uuid|yes|sku|Scoped FK|
|requested|numeric(18,4)|yes||requested|
|dispatched|numeric(18,4)|yes||dispatched|
|received|numeric(18,4)|yes||received|

### stock_count

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|bin|uuid|yes|bin|Scoped FK|
|status|text|yes||status|
|cutoff|timestamptz|yes||cutoff|

### count_line

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|count_id|uuid|yes|stock_count|Scoped FK|
|sku|uuid|yes|sku|Scoped FK|
|expected|numeric(18,4)|yes||expected|
|counted|numeric(18,4)|no||counted|

### sales_order

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|outlet|uuid|yes|outlet|Scoped FK|
|customer|uuid|no|party|Scoped FK|
|staff|uuid|no|staff|Scoped FK|
|number|text|yes||Unique in tenant|
|channel|text|yes||channel|
|currency|text|yes||currency|
|status|text|yes||status|
|placed_at|timestamptz|yes||placed at|

### order_line

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|order_id|uuid|yes|sales_order|Scoped FK|
|sku|uuid|yes|sku|Scoped FK|
|qty|numeric(18,4)|yes||qty|
|unit_price|numeric(19,4)|yes||unit price|
|discount|numeric(19,4)|yes||discount|
|tax|numeric(19,4)|yes||tax|

### reservation

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|line_id|uuid|yes|order_line|Scoped FK|
|bin|uuid|yes|bin|Scoped FK|
|qty|numeric(18,4)|yes||qty|
|expires_at|timestamptz|yes||expires at|
|status|text|yes||status|

### invoice

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|order_id|uuid|yes|sales_order|Scoped FK|
|number|text|yes||Unique in tenant|
|total|numeric(19,4)|yes||total|
|status|text|yes||status|
|issued_at|timestamptz|yes||issued at|

### payment

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|invoice|uuid|yes|invoice|Scoped FK|
|method|text|yes||method|
|amount|numeric(19,4)|yes||amount|
|provider_ref|text|yes||Unique in tenant|
|status|text|yes||status|
|paid_at|timestamptz|yes||paid at|

### return_note

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|invoice|uuid|no|invoice|Scoped FK|
|receipt|uuid|no|receipt|Scoped FK|
|reason|text|yes||reason|
|status|text|yes||status|
|number|text|yes||Unique in tenant|

### return_line

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|note|uuid|yes|return_note|Scoped FK|
|item|uuid|no|order_line|Scoped FK|
|batch|uuid|no|batch|Scoped FK|
|qty|numeric(18,4)|yes||qty|
|amount|numeric(19,4)|yes||amount|

### courier

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|party|uuid|yes|party|Scoped FK|
|method|text|yes||method|
|status|text|yes||status|

### shipping_rate

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|courier|uuid|yes|courier|Scoped FK|
|zone|text|yes||zone|
|first_kg|numeric(19,4)|yes||first kg|
|extra_kg|numeric(19,4)|yes||extra kg|

### shipment

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|order_id|uuid|yes|sales_order|Scoped FK|
|courier|uuid|no|courier|Scoped FK|
|tracking_ref|text|no||tracking ref|
|status|text|yes||status|
|changed_at|timestamptz|yes||changed at|

### shipment_line

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|shipment|uuid|yes|shipment|Scoped FK|
|item|uuid|yes|order_line|Scoped FK|
|qty|numeric(18,4)|yes||qty|

### shipment_event

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|shipment|uuid|yes|shipment|Scoped FK|
|state|text|yes||state|
|occurred_at|timestamptz|yes||occurred at|
|actor_ref|text|yes||actor ref|

### cash_shift

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|outlet|uuid|yes|outlet|Scoped FK|
|staff|uuid|yes|staff|Scoped FK|
|opened_at|timestamptz|yes||opened at|
|closed_at|timestamptz|no||closed at|
|opening|numeric(19,4)|yes||opening|
|actual|numeric(19,4)|no||actual|

### cash_event

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|shift|uuid|yes|cash_shift|Scoped FK|
|kind|text|yes||kind|
|amount|numeric(19,4)|yes||amount|
|ref|text|yes||Unique in tenant|

### ledger_account

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|code|text|yes||Unique in tenant|
|name|text|yes||name|
|kind|text|yes||kind|
|currency|text|yes||currency|

### journal

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|outlet|uuid|yes|outlet|Scoped FK|
|source_ref|text|yes||Unique in tenant|
|status|text|yes||status|
|posted_at|timestamptz|no||posted at|

### posting

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|journal|uuid|yes|journal|Scoped FK|
|account|uuid|yes|ledger_account|Scoped FK|
|party|uuid|no|party|Scoped FK|
|debit|numeric(19,4)|yes||debit|
|credit|numeric(19,4)|yes||credit|

### bill

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|supplier|uuid|yes|party|Scoped FK|
|number|text|yes||Unique in tenant|
|total|numeric(19,4)|yes||total|
|due_at|date|yes||due at|
|status|text|yes||status|

### settlement

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|party|uuid|yes|party|Scoped FK|
|amount|numeric(19,4)|yes||amount|
|method|text|yes||method|
|reference|text|yes||Unique in tenant|
|occurred_at|timestamptz|yes||occurred at|

### allocation

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|settlement|uuid|yes|settlement|Scoped FK|
|bill|uuid|no|bill|Scoped FK|
|invoice|uuid|no|invoice|Scoped FK|
|amount|numeric(19,4)|yes||amount|

### cost_sheet

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|sku|uuid|no|sku|Scoped FK|
|template_name|text|yes||template name|
|inputs|jsonb|yes||inputs|
|output_qty|numeric(18,4)|yes||output qty|
|total_cost|numeric(19,4)|yes||total cost|

### survey

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|title|text|yes||title|
|questions|jsonb|yes||questions|
|status|text|yes||status|

### response

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|survey|uuid|yes|survey|Scoped FK|
|customer|uuid|no|party|Scoped FK|
|answers|jsonb|yes||answers|
|submitted_at|timestamptz|yes||submitted at|

### integration

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|provider|text|yes||provider|
|config|jsonb|yes||config|
|secret_ref|text|no||secret ref|
|status|text|yes||status|

### mapping

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|integration|uuid|yes|integration|Scoped FK|
|sku|uuid|yes|sku|Scoped FK|
|remote_id|text|yes||remote id|
|sync_status|text|yes||sync status|

### payout

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|integration|uuid|yes|integration|Scoped FK|
|order_id|uuid|yes|sales_order|Scoped FK|
|remote_ref|text|yes||Unique in tenant|
|gross|numeric(19,4)|yes||gross|
|fees|numeric(19,4)|yes||fees|
|refund|numeric(19,4)|yes||refund|
|net|numeric(19,4)|yes||net|

### approval

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|requester_ref|text|yes||requester ref|
|reviewer_ref|text|no||reviewer ref|
|target_ref|text|yes||target ref|
|status|text|yes||status|
|reason|text|no||reason|

### notification

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|recipient_ref|text|yes||recipient ref|
|channel|text|yes||channel|
|template_name|text|yes||template name|
|scheduled_at|timestamptz|yes||scheduled at|
|status|text|yes||status|

### report_definition

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|kind|text|yes||kind|
|title|text|yes||title|
|definition|jsonb|yes||definition|
|owner_ref|text|yes||owner ref|

### preference

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|scope_ref|text|yes||scope ref|
|setting|text|yes||setting|
|payload|jsonb|yes||payload|

### outbox

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|topic|text|yes||topic|
|dedupe_key|text|yes||Unique in tenant|
|payload|jsonb|yes||payload|
|status|text|yes||status|
|attempts|integer|yes||attempts|

### command_log

|Field|Type|Required|Reference|Meaning or scope|
|---|---|---|---|---|
|id|uuid|yes||Primary key|
|tenant_id|uuid|yes|tenant|Isolation boundary|
|actor_ref|text|yes||actor ref|
|request_key|text|yes||Unique in tenant|
|payload_digest|text|yes||payload digest|
|result_ref|text|yes||result ref|
|created_at|timestamptz|yes||created at|

