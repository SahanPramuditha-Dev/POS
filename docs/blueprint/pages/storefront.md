# Storefront

[Handbook](../README.md) · [UI patterns](../ui.md) · [Database](../data.md)

All designs are proposals. Shared audit notes may cover adjacent pages. Only the evidence paragraph describes the reference.

## 002 · Upload Catalog Images

Web Management · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Web editor · [Import](../ui.md#import)

File picker / mapping / dry run / error rows / commit summary. Retry by import key.

- Fields or columns — SKU, file, alt text, preview, match
- Starting tables — [media_asset](../data.md#media_asset), [product](../data.md#product)
- Route — `/admin/storefront/002` · read grant `storefront.002.read`
- Acceptance check — A failed image cannot replace an existing product photo.
- Codex recommendation — Match image filenames to SKU and color. Preview duplicate files, unmatched variants and proposed primary photos before saving.

## 003 · Section Images

Web Management · **Page** — Channel, section and category selection. Main banners, separate desktop and mobile images, naming, image and video additions and reset order.

**Proposed design** · Web editor · [Studio](../ui.md#studio)

Version list / editor / preview. Save a draft, compare to live, then publish an approved revision.

- Fields or columns — Section, device, media, position, alt text, version
- Starting tables — [media_asset](../data.md#media_asset), [content_revision](../data.md#content_revision)
- Route — `/admin/storefront/003` · read grant `storefront.003.read`
- Acceptance check — Preserve published assets when editing drafts.

## 004 · Image Gallery

Web Management · **Page** — Upload, Excel export, selection, bulk deletion, refresh and paged URL list with image, public URL, key, creation time and size.

**Proposed design** · Web editor · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Thumbnail, public URL, key, created, size, linked sections
- Starting tables — [media_asset](../data.md#media_asset)
- Route — `/admin/storefront/004` · read grant `storefront.004.read`
- Acceptance check — Block deletion of published media while it is referenced.

## 005 · Edit Sections

Web Management · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Web editor · [Studio](../ui.md#studio)

Version list / editor / preview. Save a draft, compare to live, then publish an approved revision.

- Fields or columns — Section, device, media, position, alt text, version
- Starting tables — [media_asset](../data.md#media_asset), [content_revision](../data.md#content_revision)
- Route — `/admin/storefront/005` · read grant `storefront.005.read`
- Acceptance check — A broken destination blocks publication without disturbing the live section.
- Codex recommendation — Show device previews, heading, placement, schedule and a link checker. Keep draft changes separate from the published revision.

## 006 · Enable Functionalities

Web Management · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Web editor · [Settings](../ui.md#settings)

Inherited values / scoped override / effective preview. Show a before-and-after diff and save explicitly.

- Fields or columns — Site, feature, inherited limit, enabled
- Starting tables — [site](../data.md#site), [entitlement](../data.md#entitlement)
- Route — `/admin/storefront/006` · read grant `storefront.006.read`
- Acceptance check — Disabling checkout preserves order tracking and existing orders.
- Codex recommendation — Group switches by channel and dependency. List affected storefronts and inherited plan limits before confirmation.

## 007 · Articles

Web Management · **Page** — Date range, title or slug search, tag filter and article creation. List shows category, title, slug, tags, creation and modification dates and authors, actions and pagination.

**Proposed design** · Web editor · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Title, slug, tags, revision, author, modified, publication state
- Starting tables — [content_revision](../data.md#content_revision)
- Route — `/admin/storefront/007` · read grant `storefront.007.read`
- Acceptance check — Prevent duplicate live paths.

## 008 · AI Chat Bot

Web Management · **Page** — Chat options, message field, clear and send. Selecting the sidebar link automatically presented a setup dialog with API key, system prompt, model, name, description, initial options and question/answer entries. No interaction with the dialog. Treat this destination as setup-sensitive.

**Proposed design** · Web editor · [Settings](../ui.md#settings)

Inherited values / scoped override / effective preview. Show a before-and-after diff and save explicitly.

- Fields or columns — Model, name, prompt, options, FAQ, secret reference
- Starting tables — [integration](../data.md#integration)
- Route — `/admin/storefront/008` · read grant `storefront.008.read`
- Acceptance check — Only allow secret replacement and redact logs.

## 009 · Templates

Web / Size Guide Builder · **Page** — Size guides offer five fixed visual templates and a new template option. Product Assignment includes preview.

**Proposed design** · Web editor · [Studio](../ui.md#studio)

Version list / editor / preview. Save a draft, compare to live, then publish an approved revision.

- Fields or columns — Guide, units, measurements, product, preview
- Starting tables — [size_guide](../data.md#size_guide), [product_guide](../data.md#product_guide)
- Route — `/admin/storefront/009` · read grant `storefront.009.read`
- Acceptance check — Block mixed units without conversion.

## 010 · Products

Web / Size Guide Builder · **Page** — Size guides offer five fixed visual templates and a new template option. Product Assignment includes preview.

**Proposed design** · Web editor · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Product, category, current guide, proposed guide, preview
- Starting tables — [size_guide](../data.md#size_guide), [product_guide](../data.md#product_guide), [product](../data.md#product)
- Route — `/admin/storefront/010` · read grant `storefront.010.read`
- Acceptance check — Block mixed units without conversion.

## 011 · Analytics & Tracking

Web · **Page** — Analytics overview, setup, channels, head scripts, search, history and links.

**Proposed design** · Web editor · [Settings](../ui.md#settings)

Inherited values / scoped override / effective preview. Show a before-and-after diff and save explicitly.

- Fields or columns — Site, provider, container, consent, event, status
- Starting tables — [site](../data.md#site), [integration](../data.md#integration)
- Route — `/admin/storefront/011` · read grant `storefront.011.read`
- Acceptance check — Gate tracking on consent and forbid arbitrary scripts.

## 012 · Tag Manager Setup

Web · **Page** — Tag manager provisioning fields for client, server container, Meta Pixel and Conversions API, optional TikTok Pixel and Events API. Re-provision control.

**Proposed design** · Web editor · [Settings](../ui.md#settings)

Inherited values / scoped override / effective preview. Show a before-and-after diff and save explicitly.

- Fields or columns — Site, provider, container, consent, event, status
- Starting tables — [site](../data.md#site), [integration](../data.md#integration)
- Route — `/admin/storefront/012` · read grant `storefront.012.read`
- Acceptance check — Gate tracking on consent and forbid arbitrary scripts.

## 013 · Storefront Arrangement

Web · **Page** — Observed in the original Chrome view. New Arrivals, Offers, Trending and Best Sellers sections, product search and count, drag ordering, reset and save. The empty-state guidance links New Arrivals membership to a product flag.

**Proposed design** · Web editor · [Studio](../ui.md#studio)

Version list / editor / preview. Save a draft, compare to live, then publish an approved revision.

- Fields or columns — Section, product, position, eligibility
- Starting tables — [merchandising](../data.md#merchandising), [product](../data.md#product)
- Route — `/admin/storefront/013` · read grant `storefront.013.read`
- Acceptance check — Detect concurrent reorder before publishing.
