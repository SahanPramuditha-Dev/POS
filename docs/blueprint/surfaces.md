# Product scope and application boundaries

These are original proposals for Codex Software Solutions. Only the merchant reference was observed. All client names, examples and quantities in this pack are synthetic.

## Shared platform

```mermaid
flowchart LR
  D[Platform staff] --> C[Control portal]
  M[Merchant staff] --> A[Merchant admin and POS]
  U[Shopper] --> S[Storefront per domain]
  C --> P[Provisioning and entitlements]
  A --> B[Commerce services]
  S --> F[Public catalog and checkout boundary]
  F --> B
  P --> B
  B --> DB[(PostgreSQL)]
  B --> Q[Outbox worker]
  Q --> X[Private storage and providers]
```

Use separate browser origins, authentication audiences and session cookies. The public site serves only published content and authorized shopper data. Treat the control portal as a configuration authority. A developer account has no standing right to browse merchant records. A storefront deployment can vary by brand without forking inventory or order logic.

## Control portal screen register

|ID and route|Primary UI and fields|Actions and acceptance|
|---|---|---|
|C01 /organizations|Search, ID, trading name, industry, plan, outlets, lifecycle, owner verification|Create draft, invite owner, activate after verification. Duplicate slug fails.|
|C02 /organizations/:id/outlets|Branch code, time zone, currency, warehouses, staff count, default till|Provision atomically against quota. Closing requires resolution of shifts, stock and open orders.|
|C03 /plans|Version, price interval, features, employee and outlet ceilings, effective date, trial|Clone a plan, compare affected tenants and schedule. Existing subscriptions keep their version until migration.|
|C04 /entitlements|Feature rows with industry relevance, plan, add-on, override, dependency, effective result and reason|Preview a change as a merchant role. Deny circular dependencies and require expiry on temporary access.|
|C05 /sites|Domain, proof status, certificate, theme, revision, last publish, environment|Verify ownership before routing. Preview a draft, publish atomically and roll back to a prior revision.|
|C06 /subscriptions|Plan, cycle, contracted units, usage, credit, next renewal, status|Preview invoice and scheduled change. Preserve records over quota and stop new allocations first.|
|C07 /support|Ticket, reason, tenant approval, allowed fields, duration, audit link|Grant time-limited read access, expose a visible support banner, revoke immediately on expiry. No password sharing.|
|C08 /operations|Tenant health, webhook failures, worker backlog, release cohort, backup age|Inspect redacted traces. Requeue one safe job using its original idempotency key.|
|C09 /audit|Actor, tenant, object, change summary, reason, timestamp, correlation|Search historical changes. Separate export permission. No inline mutation.|
|C10 /releases|Build, affected modules, dependencies, staging results, adoption and rollback|Canary by tenant cohort with rollback gates. Disabling a feature must retain historical read access.|

```text
Organization / Example Apparel       Active      Business v3
Outlets   Modules   Storefront   Billing   Access history
Feature      Plan    Add-on    Override    Effective     Reason
Size guide    Yes      —         —            On         Fashion
Accounting    No      Yes        —            On         Contract
Outlet quota   3       0         +1           4          Until date
Preview effect on staff            Review scheduled change
```

## Merchant onboarding

Resolve organization code, authenticate identity, then offer only assigned branches. Branch code can preselect an allowed outlet. Return generic sign-in errors and require step-up authentication for privileged users. The setup checklist covers local currency and tax rules, payment methods, stock locations, staff grants, catalog, opening balances, test receipt and domain. Use a sandbox tenant for test transactions.

## Storefront register

|ID and route|Visible components|Rules and failure states|
|---|---|---|
|S01 /|Brand header, search, banner, curated sections, collections, footer policies|Render published revision only. Suppress unavailable sections and use responsive images with alt text.|
|S02 /collections/:handle|Breadcrumb, facet counts, price range, sizes, color, availability, sort and paginated cards|Shareable filters. Reset impossible combinations. Exclude archived products and unpublished prices.|
|S03 /search|Query, suggestions, recent terms, matching products and categories|Debounce, cancel stale responses, avoid private SKU metadata, suggest alternatives on no match.|
|S04 /products/:slug|Image gallery, variant selectors, price, offer, size guide, delivery estimate and stock state|Require a valid variant. Update image, price and availability together. Never expose unit cost.|
|S05 /cart|SKU rows, edit quantity, voucher, subtotal, delivery estimate and checkout|Server reprices and explains differences. Adding to cart alone does not reserve stock.|
|S06 /checkout|Guest or account, contact, address, method, delivery quote, tax, total, consent|Validate address and inventory before reservation. Reconfirm any changed total.|
|S07 /payment|Provider-hosted fields or redirect, reference and status|Never handle raw card credentials. Pending redirects poll the existing attempt. A browser redirect cannot mark an order paid.|
|S08 /orders/:id|Confirmation, line summary, shipment milestones, tracking link and support|Require owner or expiring scoped access. Split shipments show separate tracking.|
|S09 /account|Profile, addresses, preferences, loyalty, previous orders|Reauthenticate for sensitive edits and separate marketing consent from checkout.|
|S10 /returns|Eligible items, maximum quantity, reason, preferred remedy, instructions|Validate policy and previously returned quantity. Requesting a return does not issue credit.|
|S11 /articles/:slug|Title, published date, sanitized body, related products, metadata|Return a safe unavailable page for drafts. Keep canonical URLs and redirects on slug change.|

```text
Brand           Search products                 Account   Cart
Home / Collection / Product
Main image     Product title          Price and offer
Thumbnails     Color swatches         Size guide
               Available sizes        Delivery estimate
               Quantity               Add to cart
Details        Materials              Returns policy
```

Mobile places gallery first, then price and selection, with a sticky cart action. Use brand tokens for typography, colors and imagery. Preserve accessible contrast, checkout semantics and keyboard controls across themes.

## Industry and commercial design

|Capability|Starter|Business|Professional|Enterprise|
|---|---|---|---|---|
|Users, outlet scoping, audit, accessibility and backups|Included|Included|Included|Included|
|Product, inventory, till, basic sales and returns|Included|Included|Included|Included|
|Branded web catalog and basic checkout|Included|Included|Included|Included|
|Transfers, purchase workflow and dispatch|Optional|Included|Included|Included|
|Advanced analytics, loyalty, scheduled messaging|Optional|Optional|Included|Included|
|Accounting, costing, marketplace reconciliation|Optional|Optional|Included|Included|
|Custom reports, corporate SSO and automation|By contract|By contract|Optional|Included|
|Illustrative outlets / staff|1 / 3|3 / 15|10 / 50|Contract|

Use industry presets to select defaults. Fashion uses size/color matrices, collections and guides. Bakery needs recipes, yield loss, production batches, expiries and pickup slots. Phone retail needs serialized units, warranty and repair history. Grocery needs variable weights, tare, price scales and expiry rotation. The latter three require additional discovery and schema extensions. Project boards, Scrum and full payroll are future modules outside this evidence set.

Effective access requires an active organization, valid membership, permitted outlet, applicable module, enabled dependencies, purchased or approved access, role grant and object-state checks. Explicit denies win. Evaluate quotas atomically when allocating resources. Enforce in APIs, workers and exports. Show owners the disabling reason without exposing another tenant's configuration.
