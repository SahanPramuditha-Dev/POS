# Finance

[Handbook](../README.md) · [UI patterns](../ui.md) · [Database](../data.md)

All designs are proposals. Shared audit notes may cover adjacent pages. Only the evidence paragraph describes the reference.

## 162 · Creditor

Account Management / Opening Balance · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Accountant · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Party, side, opening date, reference, amount, offset
- Starting tables — [journal](../data.md#journal), [posting](../data.md#posting), [party](../data.md#party)
- Route — `/admin/finance/162` · read grant `finance.162.read`
- Acceptance check — A mismatch prevents opening balances from posting.
- Codex recommendation — Import creditor balances by supplier, original invoice, due date and currency. Reconcile to the opening control total.

## 163 · Debtor

Account Management / Opening Balance · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Accountant · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Party, side, opening date, reference, amount, offset
- Starting tables — [journal](../data.md#journal), [posting](../data.md#posting), [party](../data.md#party)
- Route — `/admin/finance/163` · read grant `finance.163.read`
- Acceptance check — Deposits cannot be counted as overdue customer debt.
- Codex recommendation — Import outstanding customer invoices separately from deposits. Preview aging and unapplied credits.

## 164 · Voucher

Account / Petty Cash · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Accountant · [Reconcile](../ui.md#reconcile)

Expected and actual columns / difference / explanation / approval. Preserve a locked snapshot.

- Fields or columns — Petty cash fund, voucher, purpose, receipt, amount, balance
- Starting tables — [ledger_account](../data.md#ledger_account), [journal](../data.md#journal), [posting](../data.md#posting)
- Route — `/admin/finance/164` · read grant `finance.164.read`
- Acceptance check — The same receipt cannot fund a second posted expense.
- Codex recommendation — Attach proof, purpose, category, fund, payee and approver. Show remaining petty cash.

## 165 · Account List

Account / Petty Cash · **Limited** — Petty cash account list opened without identifiable page-specific controls.

**Proposed design** · Accountant · [Reconcile](../ui.md#reconcile)

Expected and actual columns / difference / explanation / approval. Preserve a locked snapshot.

- Fields or columns — Petty cash fund, voucher, purpose, receipt, amount, balance
- Starting tables — [ledger_account](../data.md#ledger_account), [journal](../data.md#journal), [posting](../data.md#posting)
- Route — `/admin/finance/165` · read grant `finance.165.read`
- Acceptance check — Preserve historical transactions after deactivation.

## 166 · Reimburse

Account / Petty Cash · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Accountant · [Reconcile](../ui.md#reconcile)

Expected and actual columns / difference / explanation / approval. Preserve a locked snapshot.

- Fields or columns — Petty cash fund, voucher, purpose, receipt, amount, balance
- Starting tables — [ledger_account](../data.md#ledger_account), [journal](../data.md#journal), [posting](../data.md#posting)
- Route — `/admin/finance/166` · read grant `finance.166.read`
- Acceptance check — Reimbursement restores the fund without booking the expense twice.
- Codex recommendation — Group approved unreimbursed vouchers by fund and prepare a replenishment summary.

## 167 · Statement

Account / Cash Book · **Page** — Cash book statement has date bounds, search, export and print.

**Proposed design** · Accountant · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Account, date, reference, debit, credit, running balance, clearance
- Starting tables — [ledger_account](../data.md#ledger_account), [posting](../data.md#posting), [settlement](../data.md#settlement)
- Route — `/admin/finance/167` · read grant `finance.167.read`
- Acceptance check — Keep uncleared cheques separate from cleared cash.

## 168 · Account List

Account / Cash Book · **Limited** — Cash book account list opened without identifiable page-specific controls.

**Proposed design** · Accountant · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Account, date, reference, debit, credit, running balance, clearance
- Starting tables — [ledger_account](../data.md#ledger_account), [posting](../data.md#posting), [settlement](../data.md#settlement)
- Route — `/admin/finance/168` · read grant `finance.168.read`
- Acceptance check — Preserve historical transactions after deactivation.

## 169 · Cheque List

Account / Cheque Details · **Page** — Cheque search and date bounds.

**Proposed design** · Accountant · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Cheque reference, bank, date, amount, clearance status
- Starting tables — [settlement](../data.md#settlement)
- Route — `/admin/finance/169` · read grant `finance.169.read`
- Acceptance check — Keep uncleared cheques separate from cleared cash.

## 170 · Customer Advance

Account / Payable Entries · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Accountant · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Counterparty, reference, type, date, due, paid, balance
- Starting tables — [party](../data.md#party), [bill](../data.md#bill), [settlement](../data.md#settlement)
- Route — `/admin/finance/170` · read grant `finance.170.read`
- Acceptance check — An unapplied advance stays a liability.
- Codex recommendation — Issue an advance reference with payer, order, tender and remaining credit. Allow partial application.

## 171 · Accounts Payable (AP) Bills

Account / Payable Entries · **Page** — AP bills and service suppliers show search, export and print. Bills also show date bounds.

**Proposed design** · Accountant · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Counterparty, reference, type, date, due, paid, balance
- Starting tables — [party](../data.md#party), [bill](../data.md#bill), [settlement](../data.md#settlement)
- Route — `/admin/finance/171` · read grant `finance.171.read`
- Acceptance check — Distinguish advances from revenue and retain credit links.

## 172 · Service Suppliers

Account / Payable Entries · **Page** — AP bills and service suppliers show search, export and print. Bills also show date bounds.

**Proposed design** · Accountant · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Service supplier, type, contact, outstanding, status
- Starting tables — [party](../data.md#party)
- Route — `/admin/finance/172` · read grant `finance.172.read`
- Acceptance check — Preserve historical transactions after deactivation.

## 173 · Customer

Account / Payable Entries / Debit Note · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Accountant · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Counterparty, reference, type, date, due, paid, balance
- Starting tables — [party](../data.md#party), [bill](../data.md#bill), [settlement](../data.md#settlement)
- Route — `/admin/finance/173` · read grant `finance.173.read`
- Acceptance check — The note cannot be posted twice against the same adjustment.
- Codex recommendation — Preview the customer debit, source invoice, reason and revised balance. Require linked approval.

## 174 · Courier

Account / Payable Entries / Debit Note · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Accountant · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Counterparty, reference, type, date, due, paid, balance
- Starting tables — [party](../data.md#party), [bill](../data.md#bill), [settlement](../data.md#settlement)
- Route — `/admin/finance/174` · read grant `finance.174.read`
- Acceptance check — An unresolved dispute is excluded from automatic settlement.
- Codex recommendation — Connect a courier debit to a waybill and disputed charge. Track acceptance and later offset.

## 175 · New Bill

Account / Payable Entries / Courier Delivery · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Accountant · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Counterparty, reference, type, date, due, paid, balance
- Starting tables — [party](../data.md#party), [bill](../data.md#bill), [settlement](../data.md#settlement)
- Route — `/admin/finance/175` · read grant `finance.175.read`
- Acceptance check — A duplicate carrier invoice is held for review.
- Codex recommendation — Match billed deliveries by waybill and highlight rate, weight and COD discrepancies.

## 176 · Bill List

Account / Payable Entries / Courier Delivery · **Page** — Courier bill list has date bounds, search, export and print.

**Proposed design** · Accountant · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Counterparty, reference, type, date, due, paid, balance
- Starting tables — [party](../data.md#party), [bill](../data.md#bill), [settlement](../data.md#settlement)
- Route — `/admin/finance/176` · read grant `finance.176.read`
- Acceptance check — Distinguish advances from revenue and retain credit links.

## 177 · Supplier

Account / Payments · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Accountant · [Reconcile](../ui.md#reconcile)

Expected and actual columns / difference / explanation / approval. Preserve a locked snapshot.

- Fields or columns — Party, method, amount, references, applied, unapplied
- Starting tables — [settlement](../data.md#settlement), [allocation](../data.md#allocation), [invoice](../data.md#invoice), [bill](../data.md#bill)
- Route — `/admin/finance/177` · read grant `finance.177.read`
- Acceptance check — An excess payment remains unapplied.
- Codex recommendation — Show unpaid supplier documents, credits and suggested allocations. Allow partial settlement.

## 178 · Return Associate

Account / Payments · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Accountant · [Reconcile](../ui.md#reconcile)

Expected and actual columns / difference / explanation / approval. Preserve a locked snapshot.

- Fields or columns — Party, method, amount, references, applied, unapplied
- Starting tables — [settlement](../data.md#settlement), [allocation](../data.md#allocation), [invoice](../data.md#invoice), [bill](../data.md#bill)
- Route — `/admin/finance/178` · read grant `finance.178.read`
- Acceptance check — No payment or credit is posted by linking a document.
- Codex recommendation — Clarify Return Associate with the merchant. Prototype a read-only link from supplier payments to return notes and credit balances.

## 179 · Bills

Account / Payments · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Accountant · [Reconcile](../ui.md#reconcile)

Expected and actual columns / difference / explanation / approval. Preserve a locked snapshot.

- Fields or columns — Party, method, amount, references, applied, unapplied
- Starting tables — [settlement](../data.md#settlement), [allocation](../data.md#allocation), [invoice](../data.md#invoice), [bill](../data.md#bill)
- Route — `/admin/finance/179` · read grant `finance.179.read`
- Acceptance check — A bill already in another pending batch is excluded.
- Codex recommendation — Select approved bills by due date and currency. Preview payment batch totals and beneficiary changes.

## 180 · Customer Receipt

Account / Receipts · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Accountant · [Reconcile](../ui.md#reconcile)

Expected and actual columns / difference / explanation / approval. Preserve a locked snapshot.

- Fields or columns — Party, method, amount, references, applied, unapplied
- Starting tables — [settlement](../data.md#settlement), [allocation](../data.md#allocation), [invoice](../data.md#invoice), [bill](../data.md#bill)
- Route — `/admin/finance/180` · read grant `finance.180.read`
- Acceptance check — A partial receipt leaves the correct outstanding balance.
- Codex recommendation — Allocate receipts across customer invoices and display any remaining credit.

## 181 · Courier Receipt

Account / Receipts · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Accountant · [Reconcile](../ui.md#reconcile)

Expected and actual columns / difference / explanation / approval. Preserve a locked snapshot.

- Fields or columns — Party, method, amount, references, applied, unapplied
- Starting tables — [settlement](../data.md#settlement), [allocation](../data.md#allocation), [invoice](../data.md#invoice), [bill](../data.md#bill)
- Route — `/admin/finance/181` · read grant `finance.181.read`
- Acceptance check — Unmatched remittances stay in suspense.
- Codex recommendation — Match COD remittances against dispatch references, fees, returns and expected cash.

## 182 · Return Associate

Account / Receipts · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Accountant · [Reconcile](../ui.md#reconcile)

Expected and actual columns / difference / explanation / approval. Preserve a locked snapshot.

- Fields or columns — Party, method, amount, references, applied, unapplied
- Starting tables — [settlement](../data.md#settlement), [allocation](../data.md#allocation), [invoice](../data.md#invoice), [bill](../data.md#bill)
- Route — `/admin/finance/182` · read grant `finance.182.read`
- Acceptance check — A credit cannot simultaneously reduce an invoice and be refunded.
- Codex recommendation — Clarify Return Associate on receipts separately. Show possible customer return credits and existing applications side by side.

## 183 · Template

Account / Costing · **Page** — Costing templates have search and reload. Product costing combines template, product, batch ID and cut quantity with apply, reset and save.

**Proposed design** · Accountant · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Template, product, batch, materials, labor, cut quantity, unit cost
- Starting tables — [cost_sheet](../data.md#cost_sheet), [sku](../data.md#sku)
- Route — `/admin/finance/183` · read grant `finance.183.read`
- Acceptance check — Require positive output and version all inputs.

## 184 · Product Costing

Account / Costing · **Page** — Costing templates have search and reload. Product costing combines template, product, batch ID and cut quantity with apply, reset and save.

**Proposed design** · Accountant · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Template, product, batch, materials, labor, cut quantity, unit cost
- Starting tables — [cost_sheet](../data.md#cost_sheet), [sku](../data.md#sku)
- Route — `/admin/finance/184` · read grant `finance.184.read`
- Acceptance check — Require positive output and version all inputs.

## 185 · Template Input

Account / Costing · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Accountant · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Template, product, batch, materials, labor, cut quantity, unit cost
- Starting tables — [cost_sheet](../data.md#cost_sheet), [sku](../data.md#sku)
- Route — `/admin/finance/185` · read grant `finance.185.read`
- Acceptance check — Zero yield blocks cost calculation.
- Codex recommendation — Version input quantities, units, scrap allowance, labor and overhead. Preview unit cost at planned yield.
