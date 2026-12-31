# Codex commerce platform · build handbook

Start with the [searchable page explorer](index.html). Search a module, ID, screen title, field or table. Use the evidence filter to distinguish 155 page observations, 5 limited views and 55 menu-only destinations. Open the [original audit](../reference-analysis/green-cloud.md) for the source inventory.

**Scope** — 215 merchant destinations across 12 modules, including 72 report pages. The additional 10 control portal and 11 storefront screens are proposed designs. All routes, roles, schema, calculations, acceptance checks and package boundaries are proposals. No live database, source code, API, hidden options or production workflow outcomes were examined.

## Research expansion

The [explorer](index.html) and [CSV register](pages.csv) contain 235 entries. The original 215 audit IDs are unchanged. Each of the 55 menu-only pages now has its own Codex recommendation and acceptance check. Select Proposed to isolate 20 new designs, X01–X20. They are excluded from audit coverage counts.

- [Public research and source limitations](research.md) separates product claims from design suggestions and items awaiting video evidence.
- [Order imports, WhatsApp and stock requests](channels.md) covers draft capture, matching, messaging, posting controls, extensions to the data model and pilot tests.
- [20 proposed pages](pages/extensions.md) covers channel workflows, stock routing, CRM, production, service jobs and settlement exceptions.

## Reading paths

|Purpose|Document|
|---|---|
|Define the product, industries, plans and application boundaries|[Platform and storefront screens](surfaces.md)|
|Design merchant screens and reusable tables|[UI patterns, wireframes and states](ui.md)|
|Trace stock, payment, fulfillment and financial effects|[Business workflows](workflows.md)|
|Implement reports and verify totals|[Metrics and reporting grain](metrics.md)|
|Design backend permissions and integrations|[API and operations contracts](engineering.md)|
|Inspect the proposed PostgreSQL model|[Data dictionary and diagram](data.md) · [64-table SQL draft](schema.sql) · [421 column CSV](columns.csv)|
|Prioritize development and test releases|[Delivery gates and 24 acceptance scenarios](delivery.md)|
|Filter or import page requirements|[Page register CSV](pages.csv)|

## Merchant modules

|Module|Reference IDs|Pages|Main outcome|
|---|---|---:|---|
|[Overview](pages/overview.md)|000–001|2|Measure performance and investigate exceptions|
|[Storefront management](pages/storefront.md)|002–013|12|Manage content, sizing, tracking and merchandising|
|[Catalog](pages/catalog.md)|014–026|13|Maintain products, variants, prices and promotions|
|[Stock](pages/stock.md)|027–054|28|Receive, locate, transfer, count and return units|
|[Delivery](pages/delivery.md)|055–064|10|Configure couriers and process shipment queues|
|[Sales](pages/sales.md)|065–077|13|Control orders, invoices, tenders and shifts|
|[Reporting](pages/reporting.md)|078–149|72|Analyze sales, stock, finance and exceptions|
|[Customers](pages/customers.md)|150–155|6|Handle contacts, loyalty and surveys|
|[Employees](pages/employees.md)|156–161|6|Manage staff and rosters|
|[Finance](pages/finance.md)|162–185|24|Track accounts, settlements and costs|
|[Access](pages/access.md)|186–194|9|Scope users, roles and notifications|
|[System](pages/system.md)|195–214|20|Manage integrations, approvals, logs and templates|

## How to use one page

For a packing screen, open [060 in the explorer](index.html#060). Read the audit paragraph, then the proposed queue pattern and required data. Follow the shipment tables and state guards. Use T12 and T21 in the acceptance suite. Treat the read grant as a planning identifier. Define separate transition and exception permissions before implementation.

For adjacent pages the source sometimes groups evidence. Shared text describes the group collectively. Field lists are a design starting point. A logical table link does not guarantee every proposed field exists in the SQL draft. See the extension backlog in the dictionary. Do not deploy the schema without migrations, application grants, transaction rules and domain review.

## Maintenance

Edit the source audit, model.txt, spec.txt, overrides.txt, suggestions.txt and extensions.txt. Run python build.py in this directory to regenerate the merchant pages, CSVs, data dictionary, SQL and explorer. The dictionary introduction lives in data-intro.md. Run python publish.py with markdown-it-py installed to refresh the browser edition and archive. Keep the audit and blueprint folders together. Use IDs as text to preserve leading zeros.

Glossary — SKU means stock keeping unit, PO means purchase order, GRN means goods received note, COD means cash on delivery, AOV means average order value, RLS means row-level security and SLA means service-level agreement. A template is a reusable layout. A revision is a version of a specific document or site.
