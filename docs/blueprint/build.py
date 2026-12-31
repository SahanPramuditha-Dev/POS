from pathlib import Path
import csv,json,re,os
os.chdir(Path(__file__).resolve().parent)
def read(f):return Path(f).read_text(encoding='utf-8-sig')
def write(f,v):Path(f).write_text(v,encoding='utf8')
def table(f,rows):
 with open(f,'w',encoding='utf-8-sig',newline='') as h:csv.writer(h).writerows(rows)
audit=read('../reference-analysis/green-cloud.md')
def ids(s):
 a,*b=map(int,s.split('-'))
 return range(a,(b or [a])[0]+1)
names={};notes={};spec={}
for key,path,title in re.findall(r'^\|(\d[\d-]*)\|([^|\n]+)\|([^|\n]+)\|',audit,re.M):
 ns=ids(key);ts=title.split(', ')
 if ns.start==95:ts=[x+' / Bill Wise' for x in ['Quotation','Sales Order','Job Note','Service']]
 if ns.start==100:ts=[a+' / '+b for a in ['Stock Transfer','Stock Receive','Stock Take List','Stock Check List'] for b in ['Summary','Details']]
 if ns.start==114:ts=['PO / PO Wise','Cashier / Day End']
 if ns.start in (95,114):path='Reports'
 assert len(ts)==len(ns),(key,ts)
 for i,n in zip(ns,ts):names[i]=path,n.replace('Cancellationn','Cancellation')
for key,body in re.findall(r'^### (\d+) [^\n]+\n\n(.*?)(?=\n##)',audit,re.M|re.S):notes[int(key)]=body.strip().replace('\n',' ')
for key,body in re.findall(r'^\|(\d[\d-]*)\|([^|\n]+)\|$',audit.split('## Additional')[1],re.M):
 for i in ids(key):notes[i]=body
for line in read('spec.txt').splitlines():
 key,*values=line.split('|')
 for i in ids(key):
  assert i not in spec
  spec[i]=values
assert set(spec)==set(names)==set(range(215)) and len(notes)==160
sql=['BEGIN;', 'CREATE SCHEMA commerce;', 'SET LOCAL search_path = commerce, pg_catalog;']
dictionary=[['Table','Column','PostgreSQL type','Required','Reference','Constraint or purpose']]
models={}
for line in read('model.txt').splitlines():
 name,*fields=line.split();models[name]=[]
 cols=['id uuid PRIMARY KEY DEFAULT gen_random_uuid()']
 dictionary.append([name,'id','uuid','yes','','Primary key'])
 if name!='tenant':
  cols+=['tenant_id uuid NOT NULL REFERENCES tenant(id)','UNIQUE (tenant_id,id)']
  dictionary.append([name,'tenant_id','uuid','yes','tenant','Isolation boundary'])
 for token in fields:
  req='?' not in token;unique='!' in token
  key,_,ref=token.rstrip('?!').partition('@')
  k,_,typ=key.partition(':')
  typ='uuid' if ref else dict(t='timestamptz',d='date',i='integer',q='numeric(18,4)',m='numeric(19,4)',j='jsonb',b='boolean').get(typ,'text')
  models[name].append(k)
  cols.append(k+' '+typ+(' NOT NULL' if req else ''))
  if ref:cols.append(f'FOREIGN KEY (tenant_id,{k}) REFERENCES {ref}(tenant_id,id)')
  if unique:cols.append('UNIQUE ('+('' if name in ['tenant','site'] else 'tenant_id,')+k+')')
  dictionary.append([name,k,typ,'yes' if req else 'no',ref,'Unique globally' if unique and name in ['tenant','site'] else 'Unique in tenant' if unique else 'Scoped FK' if ref else k.replace('_',' ')])
 extra={'posting':'CHECK (debit>=0 AND credit>=0 AND ((debit>0) <> (credit>0)))','transfer':'CHECK (origin<>destination)','transfer_line':'CHECK (requested>=dispatched AND dispatched>=received AND received>=0)','allocation':'CHECK (num_nonnulls(bill,invoice)=1 AND amount>0)','return_note':'CHECK (num_nonnulls(invoice,receipt)=1)','return_line':'CHECK (num_nonnulls(item,batch)=1 AND qty>0)','roster':'CHECK (starts_at<ends_at)','stock_event':'CHECK (delta<>0)','order_line':'CHECK (qty>0 AND unit_price>=0 AND discount BETWEEN 0 AND qty*unit_price AND tax>=0)','voucher':'CHECK (remaining BETWEEN 0 AND initial_amount)','collection_item':'UNIQUE (tenant_id,collection,product)','mapping':'UNIQUE (tenant_id,integration,remote_id)','content_revision':'UNIQUE (tenant_id,site,path,revision)','approval':'CHECK (reviewer_ref IS NULL OR requester_ref<>reviewer_ref)'}
 if name in extra:cols.append(extra[name])
 sql.append(f"CREATE TABLE {name} (\n  "+',\n  '.join(cols)+'\n);')
 scope=('id' if name=='tenant' else 'tenant_id')+" = NULLIF(current_setting('app.tenant_id',true),'')::uuid"
 sql.extend([f'ALTER TABLE {name} ENABLE ROW LEVEL SECURITY;',f'ALTER TABLE {name} FORCE ROW LEVEL SECURITY;',f'CREATE POLICY isolation ON {name} USING ({scope}) WITH CHECK ({scope});'])
for ix in ['stock_event(bin,sku,occurred_at)','sales_order(outlet,placed_at)','order_line(order_id)','shipment(status,changed_at)','payment(invoice)','posting(journal)','audit_event(occurred_at)','notification(status,scheduled_at)','outbox(status)','reservation(bin,status)','invoice(order_id)']:
 sql.append('CREATE INDEX ON '+ix.replace('(','(tenant_id,')+';')
write('schema.sql','\n'.join(sql+['COMMIT;'])+'\n')
table('columns.csv',dictionary)
modules=['Overview','Storefront','Catalog','Stock','Delivery','Sales','Reporting','Customers','Employees','Finance','Access','System']
bounds=[0,2,14,27,55,65,78,150,156,162,186,195,215]
roles=['Owner','Web editor','Merchandiser','Stock controller','Dispatcher','Cashier','Analyst','Customer service','Roster manager','Accountant','Tenant administrator','Tenant administrator']
patterns={
'Board':'Scope bar / KPI strip / trend comparison / exceptions. Inspect an exception with the same filters.',
'List':'Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.',
'Entry':'Context header / editable fields and lines / validation summary / review. Save draft separately from posting.',
'Queue':'Age and state filters / selectable rows / selected count / transition review. Show each rejected row.',
'Report':'Scope and date range / run / totals / grouped table / detail. Export only with a separate permission.',
'Studio':'Version list / editor / preview. Save a draft, compare to live, then publish an approved revision.',
'Settings':'Inherited values / scoped override / effective preview. Show a before-and-after diff and save explicitly.',
'Import':'File picker / mapping / dry run / error rows / commit summary. Retry by import key.',
'Print':'Selection / template / copy count / preview. Require explicit print and distinguish reprints.',
'Reconcile':'Expected and actual columns / difference / explanation / approval. Preserve a locked snapshot.',
'Checkout':'Scan and search / cart lines / sticky total / tender panel. Recover unknown payment status before retry.'}
overrides={int(a):b for a,*b in (v.split('|') for v in read('overrides.txt').splitlines())}
suggestions={k:(a,b) for k,a,b in (line.split('|') for line in read('suggestions.txt').splitlines())}
assert set(suggestions)=={f'{i:03}' for i in names if i not in notes}
rows=[];Path('pages').mkdir(exist_ok=True)
for j,m in enumerate(modules):
 md=f'# {m}\n\n[Handbook](../README.md) · [UI patterns](../ui.md) · [Database](../data.md)\n\nAll designs are proposals. Shared audit notes may cover adjacent pages. Only the evidence paragraph describes the reference.\n'
 for i in range(bounds[j],bounds[j+1]):
  path,n=names[i];pattern,entities,fields,rule=spec[i];key=f'{i:03}'
  assert set(entities.split())<=models.keys()
  ev='Menu only' if i not in notes else 'Limited' if i in [155,165,168,196,202] else 'Page'
  role=roles[j]
  if i in [66,67,68,76,77]:role='Shift supervisor'
  if i==208:role='Independent reviewer'
  if i==191:role='Account holder'
  if i in (39,156,170):pattern='Entry'
  if i in (30,52,71,159,183,211):pattern='List' if i not in [30,71] else 'Entry'
  if i in (8,191,193):fields={8:fields,191:'Username, email, current password, new password, confirmation',193:fields}[i]
  if i==191:rule='Reauthenticate and revoke obsolete sessions'
  if i==71:fields='Reason code, reason, active, effective date';rule='Retire used reasons without rewriting order history'
  if i==208:entities='approval audit_event'
  if i in [200,202,203]:fields='Provider, connection state, last successful check, permissions, errors'
  if i==201:fields='Invoice, reference, gross, discount, net, sync status';entities+=' invoice'
  if i in [59,60,61,62,63,64]:rule+= '. '+['Match each pick to a reserved SKU','Verify every invoice line before sealing','Require a unique waybill for each parcel','Confirm handover before delivery','Do not restock on a status edit','Inspect condition before restock or repack'][i-59]
  if i in overrides:pattern,entities,fields=overrides[i]
  assert set(entities.split())<=models.keys()
  if i==38:rule='Never release a partial consolidation as complete'
  if i==49:rule='Use only an approved effective price for the label'
  if i in [165,168,172]:rule='Preserve historical transactions after deactivation'
  if i==159:rule='Reassign active staff before retiring a designation'
  if i==135:rule='Opening plus reimbursements less vouchers must equal closing'
  if i==193:rule='Never reveal issued credentials'
  if i==198:rule='Validate every staged row and deduplicate by import key'
  if i==4:rule='Block deletion of published media while it is referenced'
  if i==93:rule='Reconcile opening and inflows less outflows to remaining stock'
  evidence=notes.get(i,'Only the navigation label was confirmed. Validate the design with a domain owner.')
  evidence=evidence.removeprefix('- ').replace('. - ','. ')
  slug=m.lower()+'/'+key
  suggestion,rule=suggestions.get(key,('',rule))
  row=dict(ID=key,Module=m,Path=path,Page=n,Evidence=ev,Observed=evidence,Owner=role,Pattern=pattern,Layout=patterns[pattern],Fields=fields,Entities=entities,ReadPermission=m.lower()+'.'+key+'.read',Route='/admin/'+slug,Check=rule,Suggestion=suggestion)
  rows.append(row)
  md+=f"\n## {key} · {n}\n\n{path} · **{ev}** — {evidence}\n\n**Proposed design** · {role} · [{pattern}](../ui.md#{pattern.lower()})\n\n{patterns[pattern]}\n\n- Fields or columns — {fields}\n- Starting tables — "+', '.join('['+e+'](../data.md#'+e+')' for e in entities.split())+f"\n- Route — `/admin/{slug}` · read grant `{row['ReadPermission']}`\n- Acceptance check — {rule}.\n"
  if suggestion:md+=f"- Codex recommendation — {suggestion}\n"
 write('pages/'+m.lower()+'.md',md)
from extend import add_pages
add_pages(rows,read,write,patterns,models)
table('pages.csv',[list(rows[0])]+[list(x.values()) for x in rows])
write('data.md',read('data-intro.md')+'\n\n'+''.join(f'### {k}\n\n|Field|Type|Required|Reference|Meaning or scope|\n|---|---|---|---|---|\n'+''.join('|'+'|'.join(r[1:])+'|\n' for r in dictionary if r[0]==k)+'\n' for k in models))
write('index.html',read('viewer.html').replace('__ROWS__',json.dumps(rows,ensure_ascii=False).replace('</','<\\/')))
print(len(rows),len(notes),len(models),len(dictionary)-1)



