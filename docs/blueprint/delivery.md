# Delivery plan and acceptance suite

## Vertical releases

|Gate|Deliverable|Definition of done|
|---|---|---|
|0 · Foundations|C01–04, identity, tenant context, outlet, permissions, audit, staging and backups|Two synthetic tenants share codes without crossing boundaries. Restore rehearsal passes.|
|1 · First fashion sale|014–025, 028–033, 047–048, 065, 073–077, 078–080|Create two variants, receive goods, complete a split payment, print once, reconcile the drawer and verify margin.|
|2 · Web channel|002–013, 059–064, 069–072, S01–08 and C05|Publish a collection, take the last available unit, dispatch and track it without overselling.|
|3 · Operational controls|034–046, 049–058, 066–068, 099–119, S09–10|Partial transfer, stock count, return inspection and cash variance have traceable approvals.|
|4 · Finance and people|120–145, 150–194, 208–214|Statements reconcile to postings. Staff scopes, schedules and audit redaction pass review.|
|5 · Optional modules|Remaining reports, AI, integrations, S11 and C06–10|Contract tests pass for each enabled provider. Validate billing, support access and release rollback before commercial rollout.|

Release numbers suggest sequencing. Essential operational safeguards from later screens must exist before affected workflows go live.

## Acceptance fixtures

Use fictional tenants Alpha and Beta, each with branch A and SKU TEE-M. Alpha also has branch B. Create a cashier assigned only to Alpha A, a warehouse operator, reviewer, merchant owner and platform support user. Never run these tests against the audited POS.

|ID|Scenario|Required result|
|---|---|---|
|T01|Change tenant, order ID, report cursor and media key to Beta while signed in to Alpha|No records, counts, metadata or cached assets leak.|
|T02|Reuse a pooled connection without setting a tenant|Queries fail closed. A fresh Beta transaction cannot see Alpha.|
|T03|Cashier requests branch B, cost fields, publish or refund approval|Deny all four even through direct API calls.|
|T04|Two admins allocate the last plan seat concurrently|Only one succeeds. Downgrade retains existing employee history.|
|T05|Publish two concurrent revisions from one base|One wins. Stale editor sees a conflict and can compare drafts.|
|T06|Receive 12 of 20 and replay the receipt|One batch posting. Outstanding quantity 8.|
|T07|Dispatch 10, receive 7, retry the receive|Exactly 3 remain in transit and no unexplained loss.|
|T08|Two channels buy the final unit together|One reservation. Second request returns a conflict with refreshed availability.|
|T09|Provider times out after capture and later sends duplicate callbacks|One confirmed payment, one invoice and one stock consumption.|
|T10|Refund a previously returned line again|Reject the extra credit and keep stock unchanged.|
|T11|Receive damaged goods from a customer|Quarantine increases. Available stock is unchanged.|
|T12|Scan a different order into a packing batch|Reject that scan and preserve other valid selections.|
|T13|Reconcile expected 150 to actual 147|Show −3 and require reason and independent review.|
|T14|Submit an unbalanced journal or allocate 101 against 100|Reject atomically without orphan postings.|
|T15|Run the split-tender example in the metrics guide|Net 90 before return and 54 after, with one invoice.|
|T16|Export a filtered report after role removal|Deny run and download even if a previous job completed.|
|T17|Import duplicate rows and an invalid SKU|Preview errors by row. Repeating the approved import creates no duplicates.|
|T18|Grant temporary support then let access expire|All subsequent requests fail. Audit history remains.|
|T19|Use keyboard only at 200% zoom and a 360 px phone viewport|Reach every action, read errors and recover without hidden focus.|
|T20|Interrupt connection mid-sale, change price and reconnect|Recover draft and require a new quote before payment.|
|T21|Replay out-of-order delivery events|No duplicate consumption and no regression from delivered to packed.|
|T22|Ask report builder for another tenant or restricted columns|Reject before query execution.|
|T23|Turn off messaging after a scheduled job is queued|Worker checks current consent and skips unauthorized delivery.|
|T24|Restore a backup in a clean test environment|Reconcile tenant counts, ledger totals, stock and media references against checkpoint.|

## Decisions to resolve with merchants

1. Confirm currency, invoice numbering, tax inclusivity, rounding, refund windows and required retention with local advisers.
2. Choose stock cost method, allowable negative stock, reservation duration and ownership of in-transit losses.
3. Define cashier override limits, offline policy, supported scanners, receipt printers and cash drawers.
4. Agree delivery zones, courier status mappings, COD settlement timing and late payment handling.
5. Verify the 55 menu-only destinations with a sandbox or owner walkthrough. Confirm ambiguous terms such as POQ, WB Attach, Return Associate and WDC before naming features.
6. Validate package limits, integration contracts, branch governance and willingness to pay. Plan examples are hypotheses.

## Release evidence

For each gate capture test run, fixture version, implementation revision, approver, migration rehearsal, rollback trigger and known limitations. A page observation confirms a visible label only. No test above was executed against the reference system.
