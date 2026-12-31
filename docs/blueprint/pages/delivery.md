# Delivery

[Handbook](../README.md) · [UI patterns](../ui.md) · [Database](../data.md)

All designs are proposals. Shared audit notes may cover adjacent pages. Only the evidence paragraph describes the reference.

## 055 · New Courier

Delivery Management / Courier · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Dispatcher · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Code, name, address, phone, charge method, API mode
- Starting tables — [courier](../data.md#courier), [party](../data.md#party)
- Route — `/admin/delivery/055` · read grant `delivery.055.read`
- Acceptance check — An unverified carrier cannot receive live shipments.
- Codex recommendation — Capture carrier service zones, pickup cutoffs, weight rounding, COD terms and a test-mode connection.

## 056 · Courier List

Delivery Management / Courier · **Page** — Courier code, description, address, city, two contact numbers, creation metadata, status, API and delivery charge method. Search, export, edit and delete.

**Proposed design** · Dispatcher · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Courier, method, district, city, zone, base rate, extra kg
- Starting tables — [courier](../data.md#courier), [shipping_rate](../data.md#shipping_rate)
- Route — `/admin/delivery/056` · read grant `delivery.056.read`
- Acceptance check — Resolve exactly one effective rate for an address.

## 057 · Shipping Method

Delivery Management / Courier · **Page** — Shipping group, method, description, creation and modification metadata, search, bulk delete, reset and edit.

**Proposed design** · Dispatcher · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Courier, method, district, city, zone, base rate, extra kg
- Starting tables — [courier](../data.md#courier), [shipping_rate](../data.md#shipping_rate)
- Route — `/admin/delivery/057` · read grant `delivery.057.read`
- Acceptance check — Resolve exactly one effective rate for an address.

## 058 · City Rates

Delivery Management / Courier · **Page** — Courier, country, district, city, method, first kilogram and additional kilogram rates, zone, creation metadata, selection, search, add, edit and delete.

**Proposed design** · Dispatcher · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Courier, method, district, city, zone, base rate, extra kg
- Starting tables — [courier](../data.md#courier), [shipping_rate](../data.md#shipping_rate)
- Route — `/admin/delivery/058` · read grant `delivery.058.read`
- Acceptance check — Resolve exactly one effective rate for an address.

## 059 · Ready To Pick

Delivery / Order Fulfillment · **Page** — Picking queue has barcode selection, trolley attachment, comments, cancellation and Ready to Pack.

**Proposed design** · Dispatcher · [Queue](../ui.md#queue)

Age and state filters / selectable rows / selected count / transition review. Show each rejected row.

- Fields or columns — Order, age, barcode, courier, tracking, pieces, state
- Starting tables — [shipment](../data.md#shipment), [shipment_line](../data.md#shipment_line), [shipment_event](../data.md#shipment_event)
- Route — `/admin/delivery/059` · read grant `delivery.059.read`
- Acceptance check — Validate the prior state and record actor and timestamp. Match each pick to a reserved SKU.

## 060 · Ready To Pack

Delivery / Order Fulfillment · **Page** — Packing queue has invoice scan and verification, comments, cancellation and Packed.

**Proposed design** · Dispatcher · [Queue](../ui.md#queue)

Age and state filters / selectable rows / selected count / transition review. Show each rejected row.

- Fields or columns — Order, age, barcode, courier, tracking, pieces, state
- Starting tables — [shipment](../data.md#shipment), [shipment_line](../data.md#shipment_line), [shipment_event](../data.md#shipment_event)
- Route — `/admin/delivery/060` · read grant `delivery.060.read`
- Acceptance check — Validate the prior state and record actor and timestamp. Verify every invoice line before sealing.

## 061 · Ready To Dispatch

Delivery / Order Fulfillment · **Page** — Dispatch queue has barcode selection, WB Attach, comments, cancellation and Dispatched.

**Proposed design** · Dispatcher · [Queue](../ui.md#queue)

Age and state filters / selectable rows / selected count / transition review. Show each rejected row.

- Fields or columns — Order, age, barcode, courier, tracking, pieces, state
- Starting tables — [shipment](../data.md#shipment), [shipment_line](../data.md#shipment_line), [shipment_event](../data.md#shipment_event)
- Route — `/admin/delivery/061` · read grant `delivery.061.read`
- Acceptance check — Validate the prior state and record actor and timestamp. Require a unique waybill for each parcel.

## 062 · Dispatched

Delivery / Order Fulfillment · **Page** — Dispatched orders show barcode selection, comments, Returned and Delivered.

**Proposed design** · Dispatcher · [Queue](../ui.md#queue)

Age and state filters / selectable rows / selected count / transition review. Show each rejected row.

- Fields or columns — Order, age, barcode, courier, tracking, pieces, state
- Starting tables — [shipment](../data.md#shipment), [shipment_line](../data.md#shipment_line), [shipment_event](../data.md#shipment_event)
- Route — `/admin/delivery/062` · read grant `delivery.062.read`
- Acceptance check — Validate the prior state and record actor and timestamp. Confirm handover before delivery.

## 063 · Delivered

Delivery / Order Fulfillment · **Page** — Both have search, print, barcode selection and comments. Delivered shows cancellation. Returned shows Move To Packed Orders. All six queues expose Select All.

**Proposed design** · Dispatcher · [Queue](../ui.md#queue)

Age and state filters / selectable rows / selected count / transition review. Show each rejected row.

- Fields or columns — Order, age, barcode, courier, tracking, pieces, state
- Starting tables — [shipment](../data.md#shipment), [shipment_line](../data.md#shipment_line), [shipment_event](../data.md#shipment_event)
- Route — `/admin/delivery/063` · read grant `delivery.063.read`
- Acceptance check — Validate the prior state and record actor and timestamp. Do not restock on a status edit.

## 064 · Returned

Delivery / Order Fulfillment · **Page** — Both have search, print, barcode selection and comments. Delivered shows cancellation. Returned shows Move To Packed Orders. All six queues expose Select All.

**Proposed design** · Dispatcher · [Queue](../ui.md#queue)

Age and state filters / selectable rows / selected count / transition review. Show each rejected row.

- Fields or columns — Order, age, barcode, courier, tracking, pieces, state
- Starting tables — [shipment](../data.md#shipment), [shipment_line](../data.md#shipment_line), [shipment_event](../data.md#shipment_event)
- Route — `/admin/delivery/064` · read grant `delivery.064.read`
- Acceptance check — Validate the prior state and record actor and timestamp. Inspect condition before restock or repack.
