# Green Cloud POS feature reference

Observed in the merchant control panel, build dated 24 December 2026. Numbers are local reference IDs following sidebar order. This records one signed-in account's visible scope. A menu entry proves only that a destination is listed. See the page notes for controls actually observed. No business records are included.

## Navigation index

| IDs | Sidebar path | Destinations in order |
|---|---|---|
|000-001|Dashboard|Sales Overview, P&L Overview|
|002-008|Web Management|Upload Catalog Images, Section Images, Image Gallery, Edit Sections, Enable Functionalities, Articles, AI Chat Bot|
|009-010|Web / Size Guide Builder|Templates, Products|
|011-013|Web|Analytics & Tracking, Tag Manager Setup, Storefront Arrangement|
|014-016|Product Management|Create Product Catalog, New Product, Gift Voucher|
|017-018|Product / Product List|Active Products, Archive Products|
|019-026|Product|Bundle List, Brand List, Variant List, Product Category, Collection List, Discount Offers, Price List, Tag List|
|027-030|Stock Management|Opening Stock, Purchase Order, Goods Received Note, Put Away Task|
|031-033|Stock / Stock View|Current Stock, Stock History, Stock Movement|
|034-035|Stock / Stock Transfer|Inter-Location Transfer, Outlet Stock Requisition|
|036-038|Stock / Stock Receive|Inter-Location Receive, POQ Receive, Web Order Consolidation|
|039-040|Stock / Supplier|New Supplier, Supplier List|
|041|Stock|Barcode Print|
|042-043|Stock / Return Note / Supplier Return|GRN Wise, Item Wise|
|044-046|Stock / Return Note / Customer Return|Invoice Wise, Item Wise, Outlet Wise|
|047-048|Stock / Stock Location|Warehouse, Bin|
|049-050|Stock / Price Tag|New Price Tag, Price Tag List|
|051-052|Stock / Stock Take|New Stock Take, Stock Take List|
|053-054|Stock / Adjustments|Sale Price Adjustment, Cost Price Adjustment|
|055-058|Delivery Management / Courier|New Courier, Courier List, Shipping Method, City Rates|
|059-064|Delivery / Order Fulfillment|Ready To Pick, Ready To Pack, Ready To Dispatch, Dispatched, Delivered, Returned|
|065-072|Sales Management|Invoice, Day End, Daily Reconciliation, Day-End Variance, Online Orders, Sales Orders, Cancellations, Order Summary|
|073-077|Sales / Cashier|Cash Float, Cash In, Cash Withdraw, Cashier Balance, Cashier Shift|
|078-094|Report Management / Sales Reports|Bill Wise, Item Wise, Product Wise, Outlet Wise, Supplier Wise, Sales Person Wise, Date Wise, Payment Wise, Customer Wise Report, Customer Wise Sales Person, Category Wise, Warehouse Wise, Sales Orders, Shipment Wise, Brand Wise, GRN Wise Sell Through, Sales Channel Wise|
|095-098|Reports / Quotation, Sales Order, Job Note, Service|Bill Wise in each of the four groups|
|099|Reports / Stock|Stock Transfers Overview|
|100-107|Reports / Stock|Stock Transfer, Stock Receive, Stock Take List and Stock Check List each have Summary and Details|
|108|Reports / Stock / Adjustments|Sale Price Adjustment|
|109-110|Reports / GRN / GRN Wise|Summary, Details|
|111-113|Reports / GRN|Master Product Wise, Aged Analysis, Comparison|
|114-115|Reports / PO, Cashier|PO Wise, Day End respectively|
|116-119|Reports / Dispatch|Bill Wise, Sales Person Wise, Item Wise, Courier Wise|
|120-122|Reports / Account / Payment Voucher|Supplier, Service Supplier, Bills|
|123-124|Reports / Account / Receipt Voucher|Customer, Courier|
|125-128|Reports / Account / Creditor|Listing, Aged Analysis, Supplier Statement, Supplier Purchase Trend|
|129-134|Reports / Account / Debtor|Customer Listing, Courier Listing, Sales Person Listing, Aged Analysis, Customer Statement, Customer Sales Trend|
|135|Reports / Account / Petty Cash Reports|Summary|
|136-139|Reports / Return / Customer Return|Bill Wise, Item Wise, Outlet Wise, Master Product Wise|
|140-142|Reports / Return / Supplier Return|GRN Wise, Item Wise, Master Product Wise|
|143-145|Reports / Cancellation|Invoice Cancellation, Booking Cancellation, Advance Payment Cancellation|
|146-149|Reports / Custom|Report Builder, Data Sources, Widget Builder, Dashboard Builder|
|150|Customer Management|Customer List|
|151-152|Customer / Barcode Print|New Customer, UUID Print|
|153|Customer / Loyalty Customer|Import|
|154-155|Customer / Experience Manager|Create New Survey, Survey Responses|
|156|Employee Management|New Employee|
|157-158|Employee / Employee List|Active Employees, Archive Employees|
|159|Employee|Designation List|
|160-161|Employee / Roster Manager|New Roster, Roster Month|
|162-163|Account Management / Opening Balance|Creditor, Debtor|
|164-166|Account / Petty Cash|Voucher, Account List, Reimburse|
|167-168|Account / Cash Book|Statement, Account List|
|169|Account / Cheque Details|Cheque List|
|170-172|Account / Payable Entries|Customer Advance, Accounts Payable (AP) Bills, Service Suppliers|
|173-174|Account / Payable Entries / Debit Note|Customer, Courier|
|175-176|Account / Payable Entries / Courier Delivery|New Bill, Bill List|
|177-179|Account / Payments|Supplier, Return Associate, Bills|
|180-182|Account / Receipts|Customer Receipt, Courier Receipt, Return Associate|
|183-185|Account / Costing|Template, Product Costing, Template Input|
|186-194|User Management|All Users, New User, All Roles, New Role, Roles Capabilities, User Settings, User Activity, User Access Codes, Notification Settings|
|195-197|System Management|Plug-Ins, Integrations, Cache|
|198-199|System / Data Uploads|Data Upload, Courier City List|
|200-207|System / API Status|Daraz API, Sales API, Shopify API, Meta Catalog, Meta Catalog Sync, UberEATS API, UberEATS Payouts, PickMe API|
|208-214|System|Approval Center, Sent Emails, Sent SMS, Scheduled Tasks, Template Builder, General Settings, Shortcut keys|

## Page notes

Only the IDs described below have page-level evidence. Controls were observed without testing their behavior.

### 000 Sales Overview

- Outlet, POS and web channel selection, time period. Daily sales, exchange redemptions and returns, refunds, delivery charges and discounts.
- Average order value, stock quantity and value, orders, SKUs and product counts. Period comparisons for net sales and gross profit.
- Top products and selling categories by revenue, top stock categories by units and value. Channel breakdown by invoice count, net sales and share.
- Fulfillment pipeline shows new orders, ready to pack, packed, dispatched and delivered. Delays over 72 hours are flagged at intermediate stages. Returned and cancelled counts and rates appear separately.
- Employee sales, orders, cancellations and conversion from created through finalized to invoiced sales orders.
- E-commerce funnel tracks page views, purchases, conversion, cart rate, daily trend and checkout drop-off.
- Shared header shows branch context, Approval Center and GC Sense. Assistant prompts cover invoices, returns, product visibility, stock counts and product creation.

### 001 P&L Overview

Outlet, sales channel, reporting period, date range calendar and preset period were visible. Financial calculations were not verified.

### 003 Section Images

Channel, section and category selection. Main banners, separate desktop and mobile images, naming, image and video additions and reset order.

### 004 Image Gallery

Upload, Excel export, selection, bulk deletion, refresh and paged URL list with image, public URL, key, creation time and size.

### 007 Articles

Date range, title or slug search, tag filter and article creation. List shows category, title, slug, tags, creation and modification dates and authors, actions and pagination.

### 008 AI Chat Bot

Chat options, message field, clear and send. Selecting the sidebar link automatically presented a setup dialog with API key, system prompt, model, name, description, initial options and question/answer entries. No interaction with the dialog. Treat this destination as setup-sensitive.

### 013 Storefront Arrangement

Observed in the original Chrome view. New Arrivals, Offers, Trending and Best Sellers sections, product search and count, drag ordering, reset and save. The empty-state guidance links New Arrivals membership to a product flag.

## Additional page observations

These rows describe visible labels and controls, including controls that could change data. No such control was clicked. Some sidebar destinations immediately displayed entry fields, including purchase orders, goods receipts, put-away, cancellation reasons and product costing. No data was entered. Empty views describe the initial display only.

| IDs | Observed features |
|---|---|
|009-010|Size guides offer five fixed visual templates and a new template option. Product Assignment includes preview.|
|011|Analytics overview, setup, channels, head scripts, search, history and links.|
|012|Tag manager provisioning fields for client, server container, Meta Pixel and Conversions API, optional TikTok Pixel and Events API. Re-provision control.|
|016|Outlet, search, date range, expiration, coupon generation, voucher creation, export, type, SKU, name, value and inventory.|
|017-018|Active product search and new product entry point. Archive export and missing product state.|
|019-020|Bundle search, creation and export. Brand search, creation, save, trends, show, edit and delete.|
|021|Variant and group images, group, code, type, value, creation metadata, search, bulk delete, reset, export and row editing.|
|022|Category search, creation, expandable hierarchy, trends and show controls.|
|023|Search by name or handle, seed from categories, type, product count or listing, channels, web visibility, subcollections, resolution, edit and delete.|
|024|Search, new offer, plugin test, pricing card sort, selectable columns, code, name, rule, type, validity dates, status, edit, duplicate and delete.|
|025-026|Price list has item search and export. Tags have search, reset and export.|
|028|Purchase order code and date, supplier, requested warehouse, note, status, product, previous and current cost, quantity, cost amount, save and clear.|
|029|Goods receipt code, supplier, cost and profit margins, receipt date, status, invoice number and date, notes, new product, Excel upload, template download, save, print and clear.|
|030|Put-away user, status, overall note, save, save and print, clear.|
|031-032|Current stock requires explicit loading and offers item search. History has date range, export and print.|
|033|Search and date bounds, SKU, title, warehouse opening stock, last receipt quantity and date, balance after receipt, current balance and total sold. Export and print.|
|040|Supplier code, name, city, country, email, search, add, export, edit and remove.|
|047-048|Warehouse and bin views both expose search, modify and remove.|
|050|Product, stock quantity and level, sale, wholesale, retail, special and web prices, creation date, search, export, print, edit and remove.|
|052|Stock take list has date bounds, item search, export and print.|
|056|Courier code, description, address, city, two contact numbers, creation metadata, status, API and delivery charge method. Search, export, edit and delete.|
|057|Shipping group, method, description, creation and modification metadata, search, bulk delete, reset and edit.|
|058|Courier, country, district, city, method, first kilogram and additional kilogram rates, zone, creation metadata, selection, search, add, edit and delete.|
|059|Picking queue has barcode selection, trolley attachment, comments, cancellation and Ready to Pack.|
|060|Packing queue has invoice scan and verification, comments, cancellation and Packed.|
|061|Dispatch queue has barcode selection, WB Attach, comments, cancellation and Dispatched.|
|062|Dispatched orders show barcode selection, comments, Returned and Delivered.|
|063-064|Both have search, print, barcode selection and comments. Delivered shows cancellation. Returned shows Move To Packed Orders. All six queues expose Select All.|
|067|Daily reconciliation compares system, actual and variance with notes, sales, payment, delivery, return and totals. Run Report, Print and Save Day End are separate actions.|
|068|Date range, run report, payment type, receipts, system, actual and variance.|
|069-070|Online and sales order views show cancellation switches, date range, search and export.|
|071|Cancellation code, reason and submit. No cancellation was requested.|
|072|Product, dates, bill and customer filters. Channel, items, invoice, courier, tracking, note, payment type, invoice and exchange dates, creator, discounts, exchanges and delivery amounts. Export and print.|
|076-077|Balance and shift views have date bounds, search, export and print. Shift adds reference, user, cancellation, delivery charge and sales by store, web, Facebook, Instagram, WhatsApp, Viber, email and phone.|
|150|Customer search, sort direction, new customer and duplicate contact merging.|
|155|Survey responses initially showed an empty state.|
|157-158|Active and archived staff show search, export, code, type, designation, name, address, city, primary and secondary contacts, status, edit and delete.|
|159|Designation search and creation.|
|161|Roster month has date selection, Sunday through Saturday columns and month save.|
|165|Petty cash account list opened without identifiable page-specific controls.|
|167|Cash book statement has date bounds, search, export and print.|
|168|Cash book account list opened without identifiable page-specific controls.|
|169|Cheque search and date bounds.|
|171-172|AP bills and service suppliers show search, export and print. Bills also show date bounds.|
|176|Courier bill list has date bounds, search, export and print.|
|183-184|Costing templates have search and reload. Product costing combines template, product, batch ID and cut quantity with apply, reset and save.|
|186|User search.|
|188|Role modification and removal controls.|
|190|Default and module-specific capabilities including cashier, reporting, stock, sales, delivery, employee, customer, product, accounts, user and system groups. Effective permissions were not tested.|
|191|Username, email, current and repeated new password fields, outlet configuration status and save.|
|192|Time range, path, advanced search, filter, reset, replay, user, description, IP, device, timestamp, body and metadata inspection.|
|194|Notification type, outlet and user targeting with bell, popup and browser push channels. Web order received is one event. Reload and save.|
|195|Promo and active filters and flags for payment plugins including bank transfer, pay at store, COD, KOKO and Mintpay.|
|196|Integrations heading only verified.|
|199|Courier city search, Excel load and reset.|
|200|Daraz activation status message.|
|201|Invoice sync status, dates, search, export, Sync All, invoice number, reference, gross, discount and net.|
|202|Shopify destination opened without identifiable page-specific controls.|
|203|Meta activation status and activate option.|
|205|Uber Eats product mapping, search, sync status, local product and price, remote item, holiday hours, availability check, preview and menu publication.|
|206|Payout period, settled orders, latest report request, payout date, remote order, local bill, gross, commission, fees, refunds and paid amount.|
|207|PickMe mapping, sync status, search, CSV export, image, reference, product code, local and remote names and prices, category.|
|208|Approvals searchable by ID, requester or request title. Details, type, priority, status and date.|
|209-210|Sent email and SMS logs filter by date and recipient email or number, with reset.|
|211|Scheduled date range and recipient, template, job type, booking number or customer name search. Filter and reset.|
|212|Built-in invoice, sales order, job note and quotation layouts. New layout, clone and default selection.|
|213|Web, invoice, invoice print and outlet settings. Publishing availability and in-stock-first product ordering.|
|214|Shortcut editing, individual and global resets. Cash input, barcode/search focus, barcode reader, advanced search, invoice save, hold and held bills.|

## Report pages

All 72 report destinations were opened through navigation. No report action was invoked. Columns reflect initial views and may vary by filter or account.

| IDs | Observed dimensions and controls |
|---|---|
|078|From and to timestamps and bill number.|
|079-080|Date range, bill count, category path, code, description or title, cost and sold prices, sold quantity, total cost, sales and profit. Item view adds detail, image and available quantity. Product view uses master code.|
|081|Outlet code and name, items, discounts, cost, sales, exchange, delivery, handling and profit.|
|082|Supplier code and name, item count, quantity, costs, sales and discounts.|
|083|Salesperson, invoices, items, quantity, gross sales, discounts, returns, delivery, net and date.|
|084|Daily bills, products, quantity, gross, discount, net, cost, cash, cards and users.|
|085|Payment type, invoice count, handling amount and percentage, amount.|
|086-087|Customer sales include code, contact, invoice count, loyalty points, delivery, discount and sales. Assignment search covers customer, address, contact and salesperson.|
|088-089|Category path and bill count or warehouse and delivery, with quantity, discounts, cost and sales.|
|090-091|Date bounds, export and print. Sales orders also show search.|
|092|Brand, bills, units sold, cost, discount and sales with search and dates.|
|093|Receipt dates, design, color and receipt search. Image, opening balance, receipts, other inflows, outflows, remaining units and percentage, page and grand totals.|
|094|Sales channel, invoice count, quantity, discount, delivery, cost and sales.|
|095-098|Date bounds on all four views. Quotation uses bill number, sales order uses order number and job note uses job number.|
|099|Transfer overview with dates, batch, item or bin search and refresh.|
|100-107|Each transfer, receipt, stock take and stock check summary and detail view exposed date bounds and item search.|
|108|Date, product code and title search. Batch, cost, old and new price, change, quantity, value impact, reason and adjusting user.|
|109-110|Receipt summary relates supplier, GRN, PO and invoice with product count, quantity, free issues, sales, cost, VAT, invoice totals and extra discounts. Details add individual products, pricing, notes, warehouse and location. Search, date, export and print.|
|111-112|Master products have date and item search. Aging shows receipt, product and stock quantity. Both show export and print.|
|113-114|PO versus GRN comparison requires report creation. PO view offers date and item search.|
|115|Date, opening, exchanges, cancellations, expenses, discounts, credit and debit note returns, direct and delivery sales, export and print.|
|116-119|Bill and courier views show dispatch reference, date, courier, amount and creation time. Bill view includes orders. Salesperson view shows invoices, delivery and two net measures. Item view links courier, dispatch, bill, tracking, product, pricing, discount, quantity, sales and salesperson.|
|120-124|Date bounds and search across vouchers. Details on supplier, customer and courier. Export and print visible on those three and bills.|
|125-126|Creditor listing shows receipt count and amount, paid and credit totals by period. Aging links receipt, PO and invoice to date, value and days due.|
|127-128|Supplier ledger has date range and unapplied credits option. Purchase trend has supplier search. Both require explicit report creation.|
|129-131|Customer, courier and salesperson listings show debtor, bill count and amount, paid and credit balances by period. Date, search and apply. Customer has detailed mode.|
|132|Debtor aging by invoice, reference, salesperson, date, amount and days due.|
|133-134|Customer ledger includes dates and optional unapplied credits. Sales trend has customer search. Both show report creation.|
|135|Petty cash summary date bounds.|
|136-139|Customer return reports have dates, export and print. Bill and outlet have search. Item includes outlet, return code, customer, payment, reason, cost, sales, warehouse, return date, creation metadata and removal control.|
|140-142|Supplier return views by receipt, item and master product each expose date bounds.|
|143-145|All cancellation views show date range, export and print. Invoice cancellation also has cancellation code or invoice number search.|
|146|AI report prompt with example questions on repeat purchasing and outlet sales. No prompt sent.|
|147-149|Data source list and empty state. Widget and dashboard builders show new and first-item creation options.|

## Implications for Codex One

These are proposed requirements based on the observations. The reference does not establish how tenants, subscription tiers or server permissions work.

- Keep master product, SKU and receipt batch separate. A fashion buyer can compare designs while a stock clerk investigates a single color or receipt. Use the same keys across 021, 033, 079, 080 and 093.
- Preserve order, invoice, shipment and payout identifiers separately. The queues at 059-064 and reports at 116-119 and 206 need different joins. Track time in each queue so delayed work remains visible.
- Give staff separate permissions for viewing totals, exporting, closing a day, approving requests and replaying activity. Test these boundaries using synthetic data.
- Start with shared catalog, stock, orders, roles and reconciliation. Offer sizing and collection tools as fashion extensions. Treat courier pricing, marketplace mapping, payout reconciliation and custom analytics as independently configurable modules.

## Coverage

The index covers 215 links across 12 sections. 160 have page observations, including sparse or empty views. The remaining 55 are menu evidence only. These include creation, transaction, import, print, sync and sensitive access destinations. No hidden options, other roles or completed workflows were tested.

Menu-only IDs are 2, 5, 6, 14, 15, 27, 34, 35, 36, 37, 38, 39, 41, 42, 43, 44, 45, 46, 49, 51, 53, 54, 55, 65, 66, 73, 74, 75, 151, 152, 153, 154, 156, 160, 162, 163, 164, 166, 170, 173, 174, 175, 177, 178, 179, 180, 181, 182, 185, 187, 189, 193, 197, 198, 204.
