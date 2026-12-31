# Customers

[Handbook](../README.md) · [UI patterns](../ui.md) · [Database](../data.md)

All designs are proposals. Shared audit notes may cover adjacent pages. Only the evidence paragraph describes the reference.

## 150 · Customer List

Customer Management · **Page** — Customer search, sort direction, new customer and duplicate contact merging.

**Proposed design** · Customer service · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Customer code, name, masked contact, points, last sale
- Starting tables — [party](../data.md#party)
- Route — `/admin/customers/150` · read grant `customers.150.read`
- Acceptance check — Preview duplicates and preserve both record histories.

## 151 · New Customer

Customer / Barcode Print · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Customer service · [Print](../ui.md#print)

Selection / template / copy count / preview. Require explicit print and distinguish reprints.

- Fields or columns — Customer, opaque identifier, template, copies
- Starting tables — [party](../data.md#party)
- Route — `/admin/customers/151` · read grant `customers.151.read`
- Acceptance check — Reprinting an existing customer label creates no duplicate profile.
- Codex recommendation — Within barcode printing, search existing contacts first. Offer minimal registration and separate optional loyalty consent.

## 152 · UUID Print

Customer / Barcode Print · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Customer service · [Print](../ui.md#print)

Selection / template / copy count / preview. Require explicit print and distinguish reprints.

- Fields or columns — Customer, opaque identifier, template, copies
- Starting tables — [party](../data.md#party)
- Route — `/admin/customers/152` · read grant `customers.152.read`
- Acceptance check — Replacing a lost label invalidates the previous identifier.
- Codex recommendation — Issue a random opaque label reference with masked preview and replacement history.

## 153 · Import

Customer / Loyalty Customer · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Customer service · [Import](../ui.md#import)

File picker / mapping / dry run / error rows / commit summary. Retry by import key.

- Fields or columns — External ID, phone, points, consent, validation
- Starting tables — [party](../data.md#party)
- Route — `/admin/customers/153` · read grant `customers.153.read`
- Acceptance check — Unknown consent stays unset and re-import cannot double points.
- Codex recommendation — Map loyalty IDs, consent source, opening points and expiry dates. Preview duplicate contacts and point adjustments.

## 154 · Create New Survey

Customer / Experience Manager · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Customer service · [Studio](../ui.md#studio)

Version list / editor / preview. Save a draft, compare to live, then publish an approved revision.

- Fields or columns — Title, version, question, answer type, required, preview
- Starting tables — [survey](../data.md#survey)
- Route — `/admin/customers/154` · read grant `customers.154.read`
- Acceptance check — Editing a published survey leaves historic responses readable.
- Codex recommendation — Build a versioned question list with conditional follow-ups, anonymous mode and a completion preview.

## 155 · Survey Responses

Customer / Experience Manager · **Limited** — Survey responses initially showed an empty state.

**Proposed design** · Customer service · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Survey, version, submitted, question, answer, consent scope
- Starting tables — [survey](../data.md#survey), [response](../data.md#response)
- Route — `/admin/customers/155` · read grant `customers.155.read`
- Acceptance check — Keep answers linked to the original question version.
