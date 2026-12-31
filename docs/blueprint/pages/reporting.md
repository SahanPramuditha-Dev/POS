# Reporting

[Handbook](../README.md) · [UI patterns](../ui.md) · [Database](../data.md)

All designs are proposals. Shared audit notes may cover adjacent pages. Only the evidence paragraph describes the reference.

## 078 · Bill Wise

Report Management / Sales Reports · **Page** — From and to timestamps and bill number.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Bill, issued time, outlet, subtotal, discount, tax, total, tender status
- Starting tables — [invoice](../data.md#invoice), [payment](../data.md#payment)
- Route — `/admin/reporting/078` · read grant `reporting.078.read`
- Acceptance check — Aggregate tenders separately before joining line totals.

## 079 · Item Wise

Report Management / Sales Reports · **Page** — Date range, bill count, category path, code, description or title, cost and sold prices, sold quantity, total cost, sales and profit. Item view adds detail, image and available quantity. Product view uses master code.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — SKU, image, category, bill count, sold, available, unit cost, sale amount, profit
- Starting tables — [order_line](../data.md#order_line), [invoice](../data.md#invoice), [sku](../data.md#sku)
- Route — `/admin/reporting/079` · read grant `reporting.079.read`
- Acceptance check — Aggregate tenders separately before joining line totals.

## 080 · Product Wise

Report Management / Sales Reports · **Page** — Date range, bill count, category path, code, description or title, cost and sold prices, sold quantity, total cost, sales and profit. Item view adds detail, image and available quantity. Product view uses master code.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Master code, title, category, bills, units, cost, sales, profit
- Starting tables — [order_line](../data.md#order_line), [invoice](../data.md#invoice), [product](../data.md#product), [sku](../data.md#sku)
- Route — `/admin/reporting/080` · read grant `reporting.080.read`
- Acceptance check — Aggregate tenders separately before joining line totals.

## 081 · Outlet Wise

Report Management / Sales Reports · **Page** — Outlet code and name, items, discounts, cost, sales, exchange, delivery, handling and profit.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Outlet, items, discount, cost, sales, exchange, delivery, handling, profit
- Starting tables — [sales_order](../data.md#sales_order), [outlet](../data.md#outlet), [invoice](../data.md#invoice)
- Route — `/admin/reporting/081` · read grant `reporting.081.read`
- Acceptance check — Aggregate tenders separately before joining line totals.

## 082 · Supplier Wise

Report Management / Sales Reports · **Page** — Supplier code and name, item count, quantity, costs, sales and discounts.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Supplier, item count, quantity, cost, discount, sales
- Starting tables — [party](../data.md#party), [batch](../data.md#batch), [order_line](../data.md#order_line)
- Route — `/admin/reporting/082` · read grant `reporting.082.read`
- Acceptance check — Aggregate tenders separately before joining line totals.

## 083 · Sales Person Wise

Report Management / Sales Reports · **Page** — Salesperson, invoices, items, quantity, gross sales, discounts, returns, delivery, net and date.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Salesperson, bills, items, gross, discounts, returns, delivery, net
- Starting tables — [staff](../data.md#staff), [sales_order](../data.md#sales_order), [invoice](../data.md#invoice)
- Route — `/admin/reporting/083` · read grant `reporting.083.read`
- Acceptance check — Aggregate tenders separately before joining line totals.

## 084 · Date Wise

Report Management / Sales Reports · **Page** — Daily bills, products, quantity, gross, discount, net, cost, cash, cards and users.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Business date, bills, quantity, gross, discount, net, cost, cash, card
- Starting tables — [invoice](../data.md#invoice), [payment](../data.md#payment)
- Route — `/admin/reporting/084` · read grant `reporting.084.read`
- Acceptance check — Aggregate tenders separately before joining line totals.

## 085 · Payment Wise

Report Management / Sales Reports · **Page** — Payment type, invoice count, handling amount and percentage, amount.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Method, invoice count, handling amount, handling rate, collected
- Starting tables — [payment](../data.md#payment), [invoice](../data.md#invoice)
- Route — `/admin/reporting/085` · read grant `reporting.085.read`
- Acceptance check — Aggregate tenders separately before joining line totals.

## 086 · Customer Wise Report

Report Management / Sales Reports · **Page** — Customer sales include code, contact, invoice count, loyalty points, delivery, discount and sales. Assignment search covers customer, address, contact and salesperson.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Customer, masked contact, bills, points, delivery, discounts, sales
- Starting tables — [party](../data.md#party), [invoice](../data.md#invoice), [sales_order](../data.md#sales_order)
- Route — `/admin/reporting/086` · read grant `reporting.086.read`
- Acceptance check — Aggregate tenders separately before joining line totals.

## 087 · Customer Wise Sales Person

Report Management / Sales Reports · **Page** — Customer sales include code, contact, invoice count, loyalty points, delivery, discount and sales. Assignment search covers customer, address, contact and salesperson.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Customer, masked contact, address area, salesperson, assignment date
- Starting tables — [party](../data.md#party), [staff](../data.md#staff), [sales_order](../data.md#sales_order)
- Route — `/admin/reporting/087` · read grant `reporting.087.read`
- Acceptance check — Aggregate tenders separately before joining line totals.

## 088 · Category Wise

Report Management / Sales Reports · **Page** — Category path and bill count or warehouse and delivery, with quantity, discounts, cost and sales.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Category path, bills, quantity, cost, discount, sales
- Starting tables — [product](../data.md#product), [sku](../data.md#sku), [order_line](../data.md#order_line)
- Route — `/admin/reporting/088` · read grant `reporting.088.read`
- Acceptance check — Aggregate tenders separately before joining line totals.

## 089 · Warehouse Wise

Report Management / Sales Reports · **Page** — Category path and bill count or warehouse and delivery, with quantity, discounts, cost and sales.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Warehouse, quantity, discount, delivery, cost, sales
- Starting tables — [warehouse](../data.md#warehouse), [stock_event](../data.md#stock_event), [order_line](../data.md#order_line)
- Route — `/admin/reporting/089` · read grant `reporting.089.read`
- Acceptance check — Aggregate tenders separately before joining line totals.

## 090 · Sales Orders

Report Management / Sales Reports · **Page** — Date bounds, export and print. Sales orders also show search.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Order, date, channel, customer, status, total
- Starting tables — [sales_order](../data.md#sales_order), [order_line](../data.md#order_line)
- Route — `/admin/reporting/090` · read grant `reporting.090.read`
- Acceptance check — Aggregate tenders separately before joining line totals.

## 091 · Shipment Wise

Report Management / Sales Reports · **Page** — Date bounds, export and print. Sales orders also show search.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Shipment, order, carrier, tracking, packed quantity, status
- Starting tables — [shipment](../data.md#shipment), [shipment_line](../data.md#shipment_line)
- Route — `/admin/reporting/091` · read grant `reporting.091.read`
- Acceptance check — Aggregate tenders separately before joining line totals.

## 092 · Brand Wise

Report Management / Sales Reports · **Page** — Brand, bills, units sold, cost, discount and sales with search and dates.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Brand, bills, units, cost, discounts, sales
- Starting tables — [product](../data.md#product), [sku](../data.md#sku), [order_line](../data.md#order_line)
- Route — `/admin/reporting/092` · read grant `reporting.092.read`
- Acceptance check — Aggregate tenders separately before joining line totals.

## 093 · GRN Wise Sell Through

Report Management / Sales Reports · **Page** — Receipt dates, design, color and receipt search. Image, opening balance, receipts, other inflows, outflows, remaining units and percentage, page and grand totals.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Design, color, GRN, date, opening, received, other in, out, balance, remaining %
- Starting tables — [batch](../data.md#batch), [receipt](../data.md#receipt), [stock_event](../data.md#stock_event), [sku](../data.md#sku)
- Route — `/admin/reporting/093` · read grant `reporting.093.read`
- Acceptance check — Reconcile opening and inflows less outflows to remaining stock.

## 094 · Sales Channel Wise

Report Management / Sales Reports · **Page** — Sales channel, invoice count, quantity, discount, delivery, cost and sales.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Channel, invoices, units, discounts, delivery, cost, sales
- Starting tables — [sales_order](../data.md#sales_order), [invoice](../data.md#invoice), [order_line](../data.md#order_line)
- Route — `/admin/reporting/094` · read grant `reporting.094.read`
- Acceptance check — Aggregate tenders separately before joining line totals.

## 095 · Quotation / Bill Wise

Reports · **Page** — Date bounds on all four views. Quotation uses bill number, sales order uses order number and job note uses job number.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Period, document number, customer, status, total
- Starting tables — [sales_order](../data.md#sales_order)
- Route — `/admin/reporting/095` · read grant `reporting.095.read`
- Acceptance check — Separate non-invoiced documents from sales.

## 096 · Sales Order / Bill Wise

Reports · **Page** — Date bounds on all four views. Quotation uses bill number, sales order uses order number and job note uses job number.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Period, document number, customer, status, total
- Starting tables — [sales_order](../data.md#sales_order)
- Route — `/admin/reporting/096` · read grant `reporting.096.read`
- Acceptance check — Separate non-invoiced documents from sales.

## 097 · Job Note / Bill Wise

Reports · **Page** — Date bounds on all four views. Quotation uses bill number, sales order uses order number and job note uses job number.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Period, document number, customer, status, total
- Starting tables — [sales_order](../data.md#sales_order)
- Route — `/admin/reporting/097` · read grant `reporting.097.read`
- Acceptance check — Separate non-invoiced documents from sales.

## 098 · Service / Bill Wise

Reports · **Page** — Date bounds on all four views. Quotation uses bill number, sales order uses order number and job note uses job number.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Period, document number, customer, status, total
- Starting tables — [sales_order](../data.md#sales_order)
- Route — `/admin/reporting/098` · read grant `reporting.098.read`
- Acceptance check — Separate non-invoiced documents from sales.

## 099 · Stock Transfers Overview

Reports / Stock · **Page** — Transfer overview with dates, batch, item or bin search and refresh.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Date, source, destination, SKU, batch, quantity, difference
- Starting tables — [transfer_line](../data.md#transfer_line), [count_line](../data.md#count_line), [stock_event](../data.md#stock_event)
- Route — `/admin/reporting/099` · read grant `reporting.099.read`
- Acceptance check — Summary must reconcile to detail at the same cutoff.

## 100 · Stock Transfer / Summary

Reports / Stock · **Page** — Each transfer, receipt, stock take and stock check summary and detail view exposed date bounds and item search.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Transfer, origin, destination, dispatch date, sent, status
- Starting tables — [transfer](../data.md#transfer), [transfer_line](../data.md#transfer_line)
- Route — `/admin/reporting/100` · read grant `reporting.100.read`
- Acceptance check — Summary must reconcile to detail at the same cutoff.

## 101 · Stock Transfer / Details

Reports / Stock · **Page** — Each transfer, receipt, stock take and stock check summary and detail view exposed date bounds and item search.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Transfer, SKU, origin bin, destination bin, dispatched, received
- Starting tables — [transfer](../data.md#transfer), [transfer_line](../data.md#transfer_line), [sku](../data.md#sku)
- Route — `/admin/reporting/101` · read grant `reporting.101.read`
- Acceptance check — Summary must reconcile to detail at the same cutoff.

## 102 · Stock Receive / Summary

Reports / Stock · **Page** — Each transfer, receipt, stock take and stock check summary and detail view exposed date bounds and item search.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Destination, transfer, received, outstanding, discrepancies
- Starting tables — [transfer](../data.md#transfer), [transfer_line](../data.md#transfer_line)
- Route — `/admin/reporting/102` · read grant `reporting.102.read`
- Acceptance check — Summary must reconcile to detail at the same cutoff.

## 103 · Stock Receive / Details

Reports / Stock · **Page** — Each transfer, receipt, stock take and stock check summary and detail view exposed date bounds and item search.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Receipt, transfer, item, batch, sent, accepted, short
- Starting tables — [transfer](../data.md#transfer), [transfer_line](../data.md#transfer_line), [sku](../data.md#sku)
- Route — `/admin/reporting/103` · read grant `reporting.103.read`
- Acceptance check — Summary must reconcile to detail at the same cutoff.

## 104 · Stock Take List / Summary

Reports / Stock · **Page** — Each transfer, receipt, stock take and stock check summary and detail view exposed date bounds and item search.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Count, warehouse, cutoff, line count, discrepancy, approval
- Starting tables — [stock_count](../data.md#stock_count), [count_line](../data.md#count_line)
- Route — `/admin/reporting/104` · read grant `reporting.104.read`
- Acceptance check — Summary must reconcile to detail at the same cutoff.

## 105 · Stock Take List / Details

Reports / Stock · **Page** — Each transfer, receipt, stock take and stock check summary and detail view exposed date bounds and item search.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Count, bin, SKU, expected, counted, variance, reviewer
- Starting tables — [stock_count](../data.md#stock_count), [count_line](../data.md#count_line), [sku](../data.md#sku)
- Route — `/admin/reporting/105` · read grant `reporting.105.read`
- Acceptance check — Summary must reconcile to detail at the same cutoff.

## 106 · Stock Check List / Summary

Reports / Stock · **Page** — Each transfer, receipt, stock take and stock check summary and detail view exposed date bounds and item search.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Check, outlet, date, checked lines, exceptions
- Starting tables — [stock_count](../data.md#stock_count), [count_line](../data.md#count_line)
- Route — `/admin/reporting/106` · read grant `reporting.106.read`
- Acceptance check — Summary must reconcile to detail at the same cutoff.

## 107 · Stock Check List / Details

Reports / Stock · **Page** — Each transfer, receipt, stock take and stock check summary and detail view exposed date bounds and item search.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Check, item, bin, scanned, expected, exception
- Starting tables — [stock_count](../data.md#stock_count), [count_line](../data.md#count_line), [sku](../data.md#sku)
- Route — `/admin/reporting/107` · read grant `reporting.107.read`
- Acceptance check — Summary must reconcile to detail at the same cutoff.

## 108 · Sale Price Adjustment

Reports / Stock / Adjustments · **Page** — Date, product code and title search. Batch, cost, old and new price, change, quantity, value impact, reason and adjusting user.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — SKU, batch, old price, new price, qty, change, user
- Starting tables — [price](../data.md#price), [audit_event](../data.md#audit_event)
- Route — `/admin/reporting/108` · read grant `reporting.108.read`
- Acceptance check — Value impact equals quantity times price difference.

## 109 · Summary

Reports / GRN / GRN Wise · **Page** — Receipt summary relates supplier, GRN, PO and invoice with product count, quantity, free issues, sales, cost, VAT, invoice totals and extra discounts. Details add individual products, pricing, notes, warehouse and location. Search, date, export and print.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — PO, GRN, supplier, product, ordered, received, outstanding, cost
- Starting tables — [purchase_line](../data.md#purchase_line), [receipt](../data.md#receipt), [batch](../data.md#batch)
- Route — `/admin/reporting/109` · read grant `reporting.109.read`
- Acceptance check — Include partial receipts without duplicating PO quantity.

## 110 · Details

Reports / GRN / GRN Wise · **Page** — Receipt summary relates supplier, GRN, PO and invoice with product count, quantity, free issues, sales, cost, VAT, invoice totals and extra discounts. Details add individual products, pricing, notes, warehouse and location. Search, date, export and print.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — PO, GRN, supplier, product, ordered, received, outstanding, cost
- Starting tables — [purchase_line](../data.md#purchase_line), [receipt](../data.md#receipt), [batch](../data.md#batch)
- Route — `/admin/reporting/110` · read grant `reporting.110.read`
- Acceptance check — Include partial receipts without duplicating PO quantity.

## 111 · Master Product Wise

Reports / GRN · **Page** — Master products have date and item search. Aging shows receipt, product and stock quantity. Both show export and print.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — PO, GRN, supplier, product, ordered, received, outstanding, cost
- Starting tables — [purchase_line](../data.md#purchase_line), [receipt](../data.md#receipt), [batch](../data.md#batch)
- Route — `/admin/reporting/111` · read grant `reporting.111.read`
- Acceptance check — Include partial receipts without duplicating PO quantity.

## 112 · Aged Analysis

Reports / GRN · **Page** — Master products have date and item search. Aging shows receipt, product and stock quantity. Both show export and print.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Receipt, received date, SKU, remaining stock, age bucket
- Starting tables — [batch](../data.md#batch), [receipt](../data.md#receipt), [stock_event](../data.md#stock_event)
- Route — `/admin/reporting/112` · read grant `reporting.112.read`
- Acceptance check — Include partial receipts without duplicating PO quantity.

## 113 · Comparison

Reports / GRN · **Page** — PO versus GRN comparison requires report creation. PO view offers date and item search.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — PO, GRN, supplier, product, ordered, received, outstanding, cost
- Starting tables — [purchase_line](../data.md#purchase_line), [receipt](../data.md#receipt), [batch](../data.md#batch)
- Route — `/admin/reporting/113` · read grant `reporting.113.read`
- Acceptance check — Include partial receipts without duplicating PO quantity.

## 114 · PO / PO Wise

Reports · **Page** — PO versus GRN comparison requires report creation. PO view offers date and item search.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — PO, GRN, supplier, product, ordered, received, outstanding, cost
- Starting tables — [purchase_line](../data.md#purchase_line), [receipt](../data.md#receipt), [batch](../data.md#batch)
- Route — `/admin/reporting/114` · read grant `reporting.114.read`
- Acceptance check — Include partial receipts without duplicating PO quantity.

## 115 · Cashier / Day End

Reports · **Page** — Date, opening, exchanges, cancellations, expenses, discounts, credit and debit note returns, direct and delivery sales, export and print.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Date, float, sales, exchanges, discounts, cancellations, refunds, expenses, closing
- Starting tables — [cash_shift](../data.md#cash_shift), [cash_event](../data.md#cash_event), [payment](../data.md#payment)
- Route — `/admin/reporting/115` · read grant `reporting.115.read`
- Acceptance check — Separate open shifts from posted totals.

## 116 · Bill Wise

Reports / Dispatch · **Page** — Bill and courier views show dispatch reference, date, courier, amount and creation time. Bill view includes orders. Salesperson view shows invoices, delivery and two net measures. Item view links courier, dispatch, bill, tracking, product, pricing, discount, quantity, sales and salesperson.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Dispatch, courier, invoice, item, tracking, amount
- Starting tables — [shipment](../data.md#shipment), [shipment_line](../data.md#shipment_line), [order_line](../data.md#order_line)
- Route — `/admin/reporting/116` · read grant `reporting.116.read`
- Acceptance check — Allocate by shipped quantity on split dispatch.

## 117 · Sales Person Wise

Reports / Dispatch · **Page** — Bill and courier views show dispatch reference, date, courier, amount and creation time. Bill view includes orders. Salesperson view shows invoices, delivery and two net measures. Item view links courier, dispatch, bill, tracking, product, pricing, discount, quantity, sales and salesperson.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Dispatch, courier, invoice, item, tracking, amount
- Starting tables — [shipment](../data.md#shipment), [shipment_line](../data.md#shipment_line), [order_line](../data.md#order_line)
- Route — `/admin/reporting/117` · read grant `reporting.117.read`
- Acceptance check — Allocate by shipped quantity on split dispatch.

## 118 · Item Wise

Reports / Dispatch · **Page** — Bill and courier views show dispatch reference, date, courier, amount and creation time. Bill view includes orders. Salesperson view shows invoices, delivery and two net measures. Item view links courier, dispatch, bill, tracking, product, pricing, discount, quantity, sales and salesperson.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Dispatch, courier, invoice, item, tracking, amount
- Starting tables — [shipment](../data.md#shipment), [shipment_line](../data.md#shipment_line), [order_line](../data.md#order_line)
- Route — `/admin/reporting/118` · read grant `reporting.118.read`
- Acceptance check — Allocate by shipped quantity on split dispatch.

## 119 · Courier Wise

Reports / Dispatch · **Page** — Bill and courier views show dispatch reference, date, courier, amount and creation time. Bill view includes orders. Salesperson view shows invoices, delivery and two net measures. Item view links courier, dispatch, bill, tracking, product, pricing, discount, quantity, sales and salesperson.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Dispatch, courier, invoice, item, tracking, amount
- Starting tables — [shipment](../data.md#shipment), [shipment_line](../data.md#shipment_line), [order_line](../data.md#order_line)
- Route — `/admin/reporting/119` · read grant `reporting.119.read`
- Acceptance check — Allocate by shipped quantity on split dispatch.

## 120 · Supplier

Reports / Account / Payment Voucher · **Page** — Date bounds and search across vouchers. Details on supplier, customer and courier. Export and print visible on those three and bills.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Party, reference, due date, original, allocated, open, overdue days
- Starting tables — [settlement](../data.md#settlement), [allocation](../data.md#allocation), [bill](../data.md#bill), [posting](../data.md#posting)
- Route — `/admin/reporting/120` · read grant `reporting.120.read`
- Acceptance check — Age outstanding amounts at the selected cutoff.

## 121 · Service Supplier

Reports / Account / Payment Voucher · **Page** — Date bounds and search across vouchers. Details on supplier, customer and courier. Export and print visible on those three and bills.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Party, reference, due date, original, allocated, open, overdue days
- Starting tables — [settlement](../data.md#settlement), [allocation](../data.md#allocation), [bill](../data.md#bill), [posting](../data.md#posting)
- Route — `/admin/reporting/121` · read grant `reporting.121.read`
- Acceptance check — Age outstanding amounts at the selected cutoff.

## 122 · Bills

Reports / Account / Payment Voucher · **Page** — Date bounds and search across vouchers. Details on supplier, customer and courier. Export and print visible on those three and bills.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Party, reference, due date, original, allocated, open, overdue days
- Starting tables — [settlement](../data.md#settlement), [allocation](../data.md#allocation), [bill](../data.md#bill), [posting](../data.md#posting)
- Route — `/admin/reporting/122` · read grant `reporting.122.read`
- Acceptance check — Age outstanding amounts at the selected cutoff.

## 123 · Customer

Reports / Account / Receipt Voucher · **Page** — Date bounds and search across vouchers. Details on supplier, customer and courier. Export and print visible on those three and bills.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Party, reference, due date, original, allocated, open, overdue days
- Starting tables — [settlement](../data.md#settlement), [allocation](../data.md#allocation), [bill](../data.md#bill), [posting](../data.md#posting)
- Route — `/admin/reporting/123` · read grant `reporting.123.read`
- Acceptance check — Age outstanding amounts at the selected cutoff.

## 124 · Courier

Reports / Account / Receipt Voucher · **Page** — Date bounds and search across vouchers. Details on supplier, customer and courier. Export and print visible on those three and bills.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Party, reference, due date, original, allocated, open, overdue days
- Starting tables — [settlement](../data.md#settlement), [allocation](../data.md#allocation), [bill](../data.md#bill), [posting](../data.md#posting)
- Route — `/admin/reporting/124` · read grant `reporting.124.read`
- Acceptance check — Age outstanding amounts at the selected cutoff.

## 125 · Listing

Reports / Account / Creditor · **Page** — Creditor listing shows receipt count and amount, paid and credit totals by period. Aging links receipt, PO and invoice to date, value and days due.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Party, reference, due date, original, allocated, open, overdue days
- Starting tables — [settlement](../data.md#settlement), [allocation](../data.md#allocation), [bill](../data.md#bill), [posting](../data.md#posting)
- Route — `/admin/reporting/125` · read grant `reporting.125.read`
- Acceptance check — Age outstanding amounts at the selected cutoff.

## 126 · Aged Analysis

Reports / Account / Creditor · **Page** — Creditor listing shows receipt count and amount, paid and credit totals by period. Aging links receipt, PO and invoice to date, value and days due.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Party, reference, due date, original, allocated, open, overdue days
- Starting tables — [settlement](../data.md#settlement), [allocation](../data.md#allocation), [bill](../data.md#bill), [posting](../data.md#posting)
- Route — `/admin/reporting/126` · read grant `reporting.126.read`
- Acceptance check — Age outstanding amounts at the selected cutoff.

## 127 · Supplier Statement

Reports / Account / Creditor · **Page** — Supplier ledger has date range and unapplied credits option. Purchase trend has supplier search. Both require explicit report creation.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Supplier, opening, debit, credit, unapplied, running balance
- Starting tables — [party](../data.md#party), [posting](../data.md#posting), [settlement](../data.md#settlement)
- Route — `/admin/reporting/127` · read grant `reporting.127.read`
- Acceptance check — Age outstanding amounts at the selected cutoff.

## 128 · Supplier Purchase Trend

Reports / Account / Creditor · **Page** — Supplier ledger has date range and unapplied credits option. Purchase trend has supplier search. Both require explicit report creation.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Supplier, period, purchase count, units, cost, change
- Starting tables — [party](../data.md#party), [purchase_order](../data.md#purchase_order), [receipt](../data.md#receipt)
- Route — `/admin/reporting/128` · read grant `reporting.128.read`
- Acceptance check — Age outstanding amounts at the selected cutoff.

## 129 · Customer Listing

Reports / Account / Debtor · **Page** — Customer, courier and salesperson listings show debtor, bill count and amount, paid and credit balances by period. Date, search and apply. Customer has detailed mode.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Party, reference, due date, original, allocated, open, overdue days
- Starting tables — [settlement](../data.md#settlement), [allocation](../data.md#allocation), [bill](../data.md#bill), [posting](../data.md#posting)
- Route — `/admin/reporting/129` · read grant `reporting.129.read`
- Acceptance check — Age outstanding amounts at the selected cutoff.

## 130 · Courier Listing

Reports / Account / Debtor · **Page** — Customer, courier and salesperson listings show debtor, bill count and amount, paid and credit balances by period. Date, search and apply. Customer has detailed mode.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Party, reference, due date, original, allocated, open, overdue days
- Starting tables — [settlement](../data.md#settlement), [allocation](../data.md#allocation), [bill](../data.md#bill), [posting](../data.md#posting)
- Route — `/admin/reporting/130` · read grant `reporting.130.read`
- Acceptance check — Age outstanding amounts at the selected cutoff.

## 131 · Sales Person Listing

Reports / Account / Debtor · **Page** — Customer, courier and salesperson listings show debtor, bill count and amount, paid and credit balances by period. Date, search and apply. Customer has detailed mode.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Party, reference, due date, original, allocated, open, overdue days
- Starting tables — [settlement](../data.md#settlement), [allocation](../data.md#allocation), [bill](../data.md#bill), [posting](../data.md#posting)
- Route — `/admin/reporting/131` · read grant `reporting.131.read`
- Acceptance check — Age outstanding amounts at the selected cutoff.

## 132 · Aged Analysis

Reports / Account / Debtor · **Page** — Debtor aging by invoice, reference, salesperson, date, amount and days due.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Party, reference, due date, original, allocated, open, overdue days
- Starting tables — [settlement](../data.md#settlement), [allocation](../data.md#allocation), [bill](../data.md#bill), [posting](../data.md#posting)
- Route — `/admin/reporting/132` · read grant `reporting.132.read`
- Acceptance check — Age outstanding amounts at the selected cutoff.

## 133 · Customer Statement

Reports / Account / Debtor · **Page** — Customer ledger includes dates and optional unapplied credits. Sales trend has customer search. Both show report creation.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Customer, opening, debit, credit, unapplied, running balance
- Starting tables — [party](../data.md#party), [posting](../data.md#posting), [settlement](../data.md#settlement)
- Route — `/admin/reporting/133` · read grant `reporting.133.read`
- Acceptance check — Age outstanding amounts at the selected cutoff.

## 134 · Customer Sales Trend

Reports / Account / Debtor · **Page** — Customer ledger includes dates and optional unapplied credits. Sales trend has customer search. Both show report creation.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Customer, period, orders, sales, returns, net, change
- Starting tables — [party](../data.md#party), [sales_order](../data.md#sales_order), [invoice](../data.md#invoice)
- Route — `/admin/reporting/134` · read grant `reporting.134.read`
- Acceptance check — Age outstanding amounts at the selected cutoff.

## 135 · Summary

Reports / Account / Petty Cash Reports · **Page** — Petty cash summary date bounds.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Fund, opening, vouchers, reimbursements, closing
- Starting tables — [ledger_account](../data.md#ledger_account), [posting](../data.md#posting), [journal](../data.md#journal)
- Route — `/admin/reporting/135` · read grant `reporting.135.read`
- Acceptance check — Opening plus reimbursements less vouchers must equal closing.

## 136 · Bill Wise

Reports / Return / Customer Return · **Page** — Customer return reports have dates, export and print. Bill and outlet have search. Item includes outlet, return code, customer, payment, reason, cost, sales, warehouse, return date, creation metadata and removal control.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Return, source, item, party, reason, quantity, credit
- Starting tables — [return_note](../data.md#return_note), [return_line](../data.md#return_line)
- Route — `/admin/reporting/136` · read grant `reporting.136.read`
- Acceptance check — Exclude draft notes and group supplier and customer returns separately.

## 137 · Item Wise

Reports / Return / Customer Return · **Page** — Customer return reports have dates, export and print. Bill and outlet have search. Item includes outlet, return code, customer, payment, reason, cost, sales, warehouse, return date, creation metadata and removal control.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Return, source, item, party, reason, quantity, credit
- Starting tables — [return_note](../data.md#return_note), [return_line](../data.md#return_line)
- Route — `/admin/reporting/137` · read grant `reporting.137.read`
- Acceptance check — Exclude draft notes and group supplier and customer returns separately.

## 138 · Outlet Wise

Reports / Return / Customer Return · **Page** — Customer return reports have dates, export and print. Bill and outlet have search. Item includes outlet, return code, customer, payment, reason, cost, sales, warehouse, return date, creation metadata and removal control.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Return, source, item, party, reason, quantity, credit
- Starting tables — [return_note](../data.md#return_note), [return_line](../data.md#return_line)
- Route — `/admin/reporting/138` · read grant `reporting.138.read`
- Acceptance check — Exclude draft notes and group supplier and customer returns separately.

## 139 · Master Product Wise

Reports / Return / Customer Return · **Page** — Customer return reports have dates, export and print. Bill and outlet have search. Item includes outlet, return code, customer, payment, reason, cost, sales, warehouse, return date, creation metadata and removal control.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Return, source, item, party, reason, quantity, credit
- Starting tables — [return_note](../data.md#return_note), [return_line](../data.md#return_line)
- Route — `/admin/reporting/139` · read grant `reporting.139.read`
- Acceptance check — Exclude draft notes and group supplier and customer returns separately.

## 140 · GRN Wise

Reports / Return / Supplier Return · **Page** — Supplier return views by receipt, item and master product each expose date bounds.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Return, source, item, party, reason, quantity, credit
- Starting tables — [return_note](../data.md#return_note), [return_line](../data.md#return_line)
- Route — `/admin/reporting/140` · read grant `reporting.140.read`
- Acceptance check — Exclude draft notes and group supplier and customer returns separately.

## 141 · Item Wise

Reports / Return / Supplier Return · **Page** — Supplier return views by receipt, item and master product each expose date bounds.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Return, source, item, party, reason, quantity, credit
- Starting tables — [return_note](../data.md#return_note), [return_line](../data.md#return_line)
- Route — `/admin/reporting/141` · read grant `reporting.141.read`
- Acceptance check — Exclude draft notes and group supplier and customer returns separately.

## 142 · Master Product Wise

Reports / Return / Supplier Return · **Page** — Supplier return views by receipt, item and master product each expose date bounds.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Return, source, item, party, reason, quantity, credit
- Starting tables — [return_note](../data.md#return_note), [return_line](../data.md#return_line)
- Route — `/admin/reporting/142` · read grant `reporting.142.read`
- Acceptance check — Exclude draft notes and group supplier and customer returns separately.

## 143 · Invoice Cancellation

Reports / Cancellation · **Page** — All cancellation views show date range, export and print. Invoice cancellation also has cancellation code or invoice number search.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Reference, date, reason, actor, reversed amount
- Starting tables — [audit_event](../data.md#audit_event), [sales_order](../data.md#sales_order)
- Route — `/admin/reporting/143` · read grant `reporting.143.read`
- Acceptance check — Keep voids separate from paid refunds.

## 144 · Booking Cancellation

Reports / Cancellation · **Page** — All cancellation views show date range, export and print. Invoice cancellation also has cancellation code or invoice number search.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Reference, date, reason, actor, reversed amount
- Starting tables — [audit_event](../data.md#audit_event), [sales_order](../data.md#sales_order)
- Route — `/admin/reporting/144` · read grant `reporting.144.read`
- Acceptance check — Keep voids separate from paid refunds.

## 145 · Advance Payment Cancellation

Reports / Cancellation · **Page** — All cancellation views show date range, export and print. Invoice cancellation also has cancellation code or invoice number search.

**Proposed design** · Analyst · [Report](../ui.md#report)

Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.

- Fields or columns — Reference, date, reason, actor, reversed amount
- Starting tables — [audit_event](../data.md#audit_event), [sales_order](../data.md#sales_order)
- Route — `/admin/reporting/145` · read grant `reporting.145.read`
- Acceptance check — Keep voids separate from paid refunds.

## 146 · Report Builder

Reports / Custom · **Page** — AI report prompt with example questions on repeat purchasing and outlet sales. No prompt sent.

**Proposed design** · Analyst · [Studio](../ui.md#studio)

Version list / editor / preview. Save a draft, compare to live, then publish an approved revision.

- Fields or columns — Source, allowed fields, dimensions, measures, chart, access
- Starting tables — [report_definition](../data.md#report_definition)
- Route — `/admin/reporting/146` · read grant `reporting.146.read`
- Acceptance check — Run only approved read models under the viewer scope.

## 147 · Data Sources

Reports / Custom · **Page** — Data source list and empty state. Widget and dashboard builders show new and first-item creation options.

**Proposed design** · Analyst · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Dataset, owner, allowed measures, freshness, state
- Starting tables — [report_definition](../data.md#report_definition)
- Route — `/admin/reporting/147` · read grant `reporting.147.read`
- Acceptance check — Run only approved read models under the viewer scope.

## 148 · Widget Builder

Reports / Custom · **Page** — Data source list and empty state. Widget and dashboard builders show new and first-item creation options.

**Proposed design** · Analyst · [Studio](../ui.md#studio)

Version list / editor / preview. Save a draft, compare to live, then publish an approved revision.

- Fields or columns — Source, allowed fields, dimensions, measures, chart, access
- Starting tables — [report_definition](../data.md#report_definition)
- Route — `/admin/reporting/148` · read grant `reporting.148.read`
- Acceptance check — Run only approved read models under the viewer scope.

## 149 · Dashboard Builder

Reports / Custom · **Page** — Data source list and empty state. Widget and dashboard builders show new and first-item creation options.

**Proposed design** · Analyst · [Studio](../ui.md#studio)

Version list / editor / preview. Save a draft, compare to live, then publish an approved revision.

- Fields or columns — Source, allowed fields, dimensions, measures, chart, access
- Starting tables — [report_definition](../data.md#report_definition)
- Route — `/admin/reporting/149` · read grant `reporting.149.read`
- Acceptance check — Run only approved read models under the viewer scope.
