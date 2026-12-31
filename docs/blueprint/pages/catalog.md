# Catalog

[Handbook](../README.md) · [UI patterns](../ui.md) · [Database](../data.md)

All designs are proposals. Shared audit notes may cover adjacent pages. Only the evidence paragraph describes the reference.

## 014 · Create Product Catalog

Product Management · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Merchandiser · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Product code, title, brand, category, variants, barcode
- Starting tables — [product](../data.md#product), [sku](../data.md#sku)
- Route — `/admin/catalog/014` · read grant `catalog.014.read`
- Acceptance check — Reject an option matrix that creates duplicate SKUs.
- Codex recommendation — Build a reusable category template with required attributes, measurement units, example values and a variant count preview.

## 015 · New Product

Product Management · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Merchandiser · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Product code, title, brand, category, variants, barcode
- Starting tables — [product](../data.md#product), [sku](../data.md#sku)
- Route — `/admin/catalog/015` · read grant `catalog.015.read`
- Acceptance check — A draft with a missing price cannot appear in search.
- Codex recommendation — Start with a simple item, matrix item or serialized item. Suggest copy from photos but require review of title, price and every variant.

## 016 · Gift Voucher

Product Management · **Page** — Outlet, search, date range, expiration, coupon generation, voucher creation, export, type, SKU, name, value and inventory.

**Proposed design** · Merchandiser · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Outlet, token suffix, value, balance, expiration
- Starting tables — [voucher](../data.md#voucher)
- Route — `/admin/catalog/016` · read grant `catalog.016.read`
- Acceptance check — Prevent simultaneous redemption beyond balance.

## 017 · Active Products

Product / Product List · **Page** — Active product search and new product entry point. Archive export and missing product state.

**Proposed design** · Merchandiser · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Code, title, category, variants, stock, status
- Starting tables — [product](../data.md#product), [sku](../data.md#sku)
- Route — `/admin/catalog/017` · read grant `catalog.017.read`
- Acceptance check — Archived items stay on historical invoices.

## 018 · Archive Products

Product / Product List · **Page** — Active product search and new product entry point. Archive export and missing product state.

**Proposed design** · Merchandiser · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Code, title, category, variants, stock, status
- Starting tables — [product](../data.md#product), [sku](../data.md#sku)
- Route — `/admin/catalog/018` · read grant `catalog.018.read`
- Acceptance check — Archived items stay on historical invoices.

## 019 · Bundle List

Product · **Page** — Bundle search, creation and export. Brand search, creation, save, trends, show, edit and delete.

**Proposed design** · Merchandiser · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Bundle, component, quantity, price, availability
- Starting tables — [product](../data.md#product), [sku](../data.md#sku)
- Route — `/admin/catalog/019` · read grant `catalog.019.read`
- Acceptance check — Block circular bundles and reserve components together.

## 020 · Brand List

Product · **Page** — Bundle search, creation and export. Brand search, creation, save, trends, show, edit and delete.

**Proposed design** · Merchandiser · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Brand, product count, trend, visibility, modified
- Starting tables — [product](../data.md#product)
- Route — `/admin/catalog/020` · read grant `catalog.020.read`
- Acceptance check — Check references before removal and reject hierarchy cycles.

## 021 · Variant List

Product · **Page** — Variant and group images, group, code, type, value, creation metadata, search, bulk delete, reset, export and row editing.

**Proposed design** · Merchandiser · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Image, group, code, option type, value, creator
- Starting tables — [sku](../data.md#sku), [product](../data.md#product)
- Route — `/admin/catalog/021` · read grant `catalog.021.read`
- Acceptance check — Check references before removal and reject hierarchy cycles.

## 022 · Product Category

Product · **Page** — Category search, creation, expandable hierarchy, trends and show controls.

**Proposed design** · Merchandiser · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Parent, name, path, products, trend, visible
- Starting tables — [product](../data.md#product)
- Route — `/admin/catalog/022` · read grant `catalog.022.read`
- Acceptance check — Check references before removal and reject hierarchy cycles.

## 023 · Collection List

Product · **Page** — Search by name or handle, seed from categories, type, product count or listing, channels, web visibility, subcollections, resolution, edit and delete.

**Proposed design** · Merchandiser · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Collection, handle, type, products, channels, web visibility
- Starting tables — [collection](../data.md#collection), [collection_item](../data.md#collection_item), [product](../data.md#product)
- Route — `/admin/catalog/023` · read grant `catalog.023.read`
- Acceptance check — Check references before removal and reject hierarchy cycles.

## 024 · Discount Offers

Product · **Page** — Search, new offer, plugin test, pricing card sort, selectable columns, code, name, rule, type, validity dates, status, edit, duplicate and delete.

**Proposed design** · Merchandiser · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Code, rule, discount, start, end, priority
- Starting tables — [promotion](../data.md#promotion)
- Route — `/admin/catalog/024` · read grant `catalog.024.read`
- Acceptance check — Resolve overlapping discounts deterministically.

## 025 · Price List

Product · **Page** — Price list has item search and export. Tags have search, reset and export.

**Proposed design** · Merchandiser · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — SKU, outlet, channel, price, valid dates
- Starting tables — [price](../data.md#price), [sku](../data.md#sku)
- Route — `/admin/catalog/025` · read grant `catalog.025.read`
- Acceptance check — Do not silently replace an effective price.

## 026 · Tag List

Product · **Page** — Price list has item search and export. Tags have search, reset and export.

**Proposed design** · Merchandiser · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Tag, usage count, visibility
- Starting tables — [product](../data.md#product)
- Route — `/admin/catalog/026` · read grant `catalog.026.read`
- Acceptance check — Preview affected products before merging tags.
