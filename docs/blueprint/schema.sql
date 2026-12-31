BEGIN;
CREATE SCHEMA commerce;
SET LOCAL search_path = commerce, pg_catalog;
CREATE TABLE tenant (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  slug text NOT NULL,
  UNIQUE (slug),
  name text NOT NULL,
  currency text NOT NULL,
  timezone text NOT NULL,
  status text NOT NULL
);
ALTER TABLE tenant ENABLE ROW LEVEL SECURITY;
ALTER TABLE tenant FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON tenant USING (id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE outlet (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  tenant_code text NOT NULL,
  UNIQUE (tenant_id,tenant_code),
  name text NOT NULL,
  timezone text NOT NULL,
  status text NOT NULL
);
ALTER TABLE outlet ENABLE ROW LEVEL SECURITY;
ALTER TABLE outlet FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON outlet USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE membership (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  outlet uuid NOT NULL,
  FOREIGN KEY (tenant_id,outlet) REFERENCES outlet(tenant_id,id),
  identity_ref text NOT NULL,
  role_name text NOT NULL,
  capabilities jsonb NOT NULL,
  status text NOT NULL
);
ALTER TABLE membership ENABLE ROW LEVEL SECURITY;
ALTER TABLE membership FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON membership USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE entitlement (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  feature text NOT NULL,
  UNIQUE (tenant_id,feature),
  source text NOT NULL,
  effective_from timestamptz NOT NULL,
  effective_until timestamptz,
  limits jsonb NOT NULL,
  enabled boolean NOT NULL
);
ALTER TABLE entitlement ENABLE ROW LEVEL SECURITY;
ALTER TABLE entitlement FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON entitlement USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE audit_event (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  actor_ref text NOT NULL,
  outlet uuid,
  FOREIGN KEY (tenant_id,outlet) REFERENCES outlet(tenant_id,id),
  action text NOT NULL,
  subject text NOT NULL,
  snapshot jsonb NOT NULL,
  occurred_at timestamptz NOT NULL
);
ALTER TABLE audit_event ENABLE ROW LEVEL SECURITY;
ALTER TABLE audit_event FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON audit_event USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE party (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  kind text NOT NULL,
  code text NOT NULL,
  UNIQUE (tenant_id,code),
  name text NOT NULL,
  email text,
  phone text,
  address jsonb NOT NULL,
  status text NOT NULL
);
ALTER TABLE party ENABLE ROW LEVEL SECURITY;
ALTER TABLE party FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON party USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE staff (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  party uuid NOT NULL,
  FOREIGN KEY (tenant_id,party) REFERENCES party(tenant_id,id),
  outlet uuid NOT NULL,
  FOREIGN KEY (tenant_id,outlet) REFERENCES outlet(tenant_id,id),
  designation text NOT NULL,
  status text NOT NULL
);
ALTER TABLE staff ENABLE ROW LEVEL SECURITY;
ALTER TABLE staff FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON staff USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE roster (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  staff uuid NOT NULL,
  FOREIGN KEY (tenant_id,staff) REFERENCES staff(tenant_id,id),
  starts_at timestamptz NOT NULL,
  ends_at timestamptz NOT NULL,
  CHECK (starts_at<ends_at)
);
ALTER TABLE roster ENABLE ROW LEVEL SECURITY;
ALTER TABLE roster FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON roster USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE product (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  code text NOT NULL,
  UNIQUE (tenant_id,code),
  title text NOT NULL,
  brand text,
  category_path text NOT NULL,
  status text NOT NULL,
  attributes jsonb NOT NULL
);
ALTER TABLE product ENABLE ROW LEVEL SECURITY;
ALTER TABLE product FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON product USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE sku (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  product uuid NOT NULL,
  FOREIGN KEY (tenant_id,product) REFERENCES product(tenant_id,id),
  code text NOT NULL,
  UNIQUE (tenant_id,code),
  barcode text,
  options jsonb NOT NULL,
  unit text NOT NULL
);
ALTER TABLE sku ENABLE ROW LEVEL SECURITY;
ALTER TABLE sku FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON sku USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE price (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  sku uuid NOT NULL,
  FOREIGN KEY (tenant_id,sku) REFERENCES sku(tenant_id,id),
  outlet uuid NOT NULL,
  FOREIGN KEY (tenant_id,outlet) REFERENCES outlet(tenant_id,id),
  channel text NOT NULL,
  amount numeric(19,4) NOT NULL,
  starts_at timestamptz NOT NULL,
  ends_at timestamptz
);
ALTER TABLE price ENABLE ROW LEVEL SECURITY;
ALTER TABLE price FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON price USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE promotion (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  code text NOT NULL,
  UNIQUE (tenant_id,code),
  rules jsonb NOT NULL,
  starts_at timestamptz NOT NULL,
  ends_at timestamptz NOT NULL,
  status text NOT NULL
);
ALTER TABLE promotion ENABLE ROW LEVEL SECURITY;
ALTER TABLE promotion FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON promotion USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE voucher (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  code_ref text NOT NULL,
  UNIQUE (tenant_id,code_ref),
  initial_amount numeric(19,4) NOT NULL,
  remaining numeric(19,4) NOT NULL,
  expires_at timestamptz NOT NULL,
  status text NOT NULL,
  CHECK (remaining BETWEEN 0 AND initial_amount)
);
ALTER TABLE voucher ENABLE ROW LEVEL SECURITY;
ALTER TABLE voucher FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON voucher USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE collection (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  handle text NOT NULL,
  UNIQUE (tenant_id,handle),
  title text NOT NULL,
  parent uuid,
  FOREIGN KEY (tenant_id,parent) REFERENCES collection(tenant_id,id),
  rules jsonb NOT NULL
);
ALTER TABLE collection ENABLE ROW LEVEL SECURITY;
ALTER TABLE collection FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON collection USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE collection_item (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  collection uuid NOT NULL,
  FOREIGN KEY (tenant_id,collection) REFERENCES collection(tenant_id,id),
  product uuid NOT NULL,
  FOREIGN KEY (tenant_id,product) REFERENCES product(tenant_id,id),
  position integer NOT NULL,
  UNIQUE (tenant_id,collection,product)
);
ALTER TABLE collection_item ENABLE ROW LEVEL SECURITY;
ALTER TABLE collection_item FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON collection_item USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE site (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  hostname text NOT NULL,
  UNIQUE (hostname),
  theme jsonb NOT NULL,
  status text NOT NULL
);
ALTER TABLE site ENABLE ROW LEVEL SECURITY;
ALTER TABLE site FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON site USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE media_asset (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  storage_key text NOT NULL,
  UNIQUE (tenant_id,storage_key),
  mime_type text NOT NULL,
  alt_text text NOT NULL,
  status text NOT NULL
);
ALTER TABLE media_asset ENABLE ROW LEVEL SECURITY;
ALTER TABLE media_asset FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON media_asset USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE content_revision (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  site uuid NOT NULL,
  FOREIGN KEY (tenant_id,site) REFERENCES site(tenant_id,id),
  path text NOT NULL,
  revision integer NOT NULL,
  body jsonb NOT NULL,
  status text NOT NULL,
  UNIQUE (tenant_id,site,path,revision)
);
ALTER TABLE content_revision ENABLE ROW LEVEL SECURITY;
ALTER TABLE content_revision FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON content_revision USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE merchandising (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  site uuid NOT NULL,
  FOREIGN KEY (tenant_id,site) REFERENCES site(tenant_id,id),
  product uuid NOT NULL,
  FOREIGN KEY (tenant_id,product) REFERENCES product(tenant_id,id),
  section text NOT NULL,
  position integer NOT NULL
);
ALTER TABLE merchandising ENABLE ROW LEVEL SECURITY;
ALTER TABLE merchandising FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON merchandising USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE size_guide (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  title text NOT NULL,
  measurements jsonb NOT NULL
);
ALTER TABLE size_guide ENABLE ROW LEVEL SECURITY;
ALTER TABLE size_guide FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON size_guide USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE product_guide (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  product uuid NOT NULL,
  FOREIGN KEY (tenant_id,product) REFERENCES product(tenant_id,id),
  guide uuid NOT NULL,
  FOREIGN KEY (tenant_id,guide) REFERENCES size_guide(tenant_id,id)
);
ALTER TABLE product_guide ENABLE ROW LEVEL SECURITY;
ALTER TABLE product_guide FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON product_guide USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE warehouse (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  outlet uuid NOT NULL,
  FOREIGN KEY (tenant_id,outlet) REFERENCES outlet(tenant_id,id),
  code text NOT NULL,
  UNIQUE (tenant_id,code),
  name text NOT NULL
);
ALTER TABLE warehouse ENABLE ROW LEVEL SECURITY;
ALTER TABLE warehouse FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON warehouse USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE bin (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  warehouse uuid NOT NULL,
  FOREIGN KEY (tenant_id,warehouse) REFERENCES warehouse(tenant_id,id),
  code text NOT NULL,
  UNIQUE (tenant_id,code),
  name text NOT NULL
);
ALTER TABLE bin ENABLE ROW LEVEL SECURITY;
ALTER TABLE bin FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON bin USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE purchase_order (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  supplier uuid NOT NULL,
  FOREIGN KEY (tenant_id,supplier) REFERENCES party(tenant_id,id),
  warehouse uuid NOT NULL,
  FOREIGN KEY (tenant_id,warehouse) REFERENCES warehouse(tenant_id,id),
  number text NOT NULL,
  UNIQUE (tenant_id,number),
  status text NOT NULL,
  ordered_at timestamptz NOT NULL
);
ALTER TABLE purchase_order ENABLE ROW LEVEL SECURITY;
ALTER TABLE purchase_order FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON purchase_order USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE purchase_line (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  purchase uuid NOT NULL,
  FOREIGN KEY (tenant_id,purchase) REFERENCES purchase_order(tenant_id,id),
  sku uuid NOT NULL,
  FOREIGN KEY (tenant_id,sku) REFERENCES sku(tenant_id,id),
  qty numeric(18,4) NOT NULL,
  unit_cost numeric(19,4) NOT NULL
);
ALTER TABLE purchase_line ENABLE ROW LEVEL SECURITY;
ALTER TABLE purchase_line FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON purchase_line USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE receipt (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  supplier uuid NOT NULL,
  FOREIGN KEY (tenant_id,supplier) REFERENCES party(tenant_id,id),
  warehouse uuid NOT NULL,
  FOREIGN KEY (tenant_id,warehouse) REFERENCES warehouse(tenant_id,id),
  number text NOT NULL,
  UNIQUE (tenant_id,number),
  invoice_ref text NOT NULL,
  status text NOT NULL,
  received_at timestamptz NOT NULL
);
ALTER TABLE receipt ENABLE ROW LEVEL SECURITY;
ALTER TABLE receipt FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON receipt USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE batch (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  receipt uuid NOT NULL,
  FOREIGN KEY (tenant_id,receipt) REFERENCES receipt(tenant_id,id),
  purchase_line uuid,
  FOREIGN KEY (tenant_id,purchase_line) REFERENCES purchase_line(tenant_id,id),
  sku uuid NOT NULL,
  FOREIGN KEY (tenant_id,sku) REFERENCES sku(tenant_id,id),
  qty numeric(18,4) NOT NULL,
  unit_cost numeric(19,4) NOT NULL,
  expiry date
);
ALTER TABLE batch ENABLE ROW LEVEL SECURITY;
ALTER TABLE batch FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON batch USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE stock_event (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  bin uuid NOT NULL,
  FOREIGN KEY (tenant_id,bin) REFERENCES bin(tenant_id,id),
  sku uuid NOT NULL,
  FOREIGN KEY (tenant_id,sku) REFERENCES sku(tenant_id,id),
  batch uuid,
  FOREIGN KEY (tenant_id,batch) REFERENCES batch(tenant_id,id),
  delta numeric(18,4) NOT NULL,
  reason text NOT NULL,
  document_ref text NOT NULL,
  occurred_at timestamptz NOT NULL,
  CHECK (delta<>0)
);
ALTER TABLE stock_event ENABLE ROW LEVEL SECURITY;
ALTER TABLE stock_event FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON stock_event USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE transfer (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  origin uuid NOT NULL,
  FOREIGN KEY (tenant_id,origin) REFERENCES bin(tenant_id,id),
  destination uuid NOT NULL,
  FOREIGN KEY (tenant_id,destination) REFERENCES bin(tenant_id,id),
  status text NOT NULL,
  number text NOT NULL,
  UNIQUE (tenant_id,number),
  CHECK (origin<>destination)
);
ALTER TABLE transfer ENABLE ROW LEVEL SECURITY;
ALTER TABLE transfer FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON transfer USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE transfer_line (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  transfer uuid NOT NULL,
  FOREIGN KEY (tenant_id,transfer) REFERENCES transfer(tenant_id,id),
  sku uuid NOT NULL,
  FOREIGN KEY (tenant_id,sku) REFERENCES sku(tenant_id,id),
  requested numeric(18,4) NOT NULL,
  dispatched numeric(18,4) NOT NULL,
  received numeric(18,4) NOT NULL,
  CHECK (requested>=dispatched AND dispatched>=received AND received>=0)
);
ALTER TABLE transfer_line ENABLE ROW LEVEL SECURITY;
ALTER TABLE transfer_line FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON transfer_line USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE stock_count (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  bin uuid NOT NULL,
  FOREIGN KEY (tenant_id,bin) REFERENCES bin(tenant_id,id),
  status text NOT NULL,
  cutoff timestamptz NOT NULL
);
ALTER TABLE stock_count ENABLE ROW LEVEL SECURITY;
ALTER TABLE stock_count FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON stock_count USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE count_line (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  count_id uuid NOT NULL,
  FOREIGN KEY (tenant_id,count_id) REFERENCES stock_count(tenant_id,id),
  sku uuid NOT NULL,
  FOREIGN KEY (tenant_id,sku) REFERENCES sku(tenant_id,id),
  expected numeric(18,4) NOT NULL,
  counted numeric(18,4)
);
ALTER TABLE count_line ENABLE ROW LEVEL SECURITY;
ALTER TABLE count_line FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON count_line USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE sales_order (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  outlet uuid NOT NULL,
  FOREIGN KEY (tenant_id,outlet) REFERENCES outlet(tenant_id,id),
  customer uuid,
  FOREIGN KEY (tenant_id,customer) REFERENCES party(tenant_id,id),
  staff uuid,
  FOREIGN KEY (tenant_id,staff) REFERENCES staff(tenant_id,id),
  number text NOT NULL,
  UNIQUE (tenant_id,number),
  channel text NOT NULL,
  currency text NOT NULL,
  status text NOT NULL,
  placed_at timestamptz NOT NULL
);
ALTER TABLE sales_order ENABLE ROW LEVEL SECURITY;
ALTER TABLE sales_order FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON sales_order USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE order_line (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  order_id uuid NOT NULL,
  FOREIGN KEY (tenant_id,order_id) REFERENCES sales_order(tenant_id,id),
  sku uuid NOT NULL,
  FOREIGN KEY (tenant_id,sku) REFERENCES sku(tenant_id,id),
  qty numeric(18,4) NOT NULL,
  unit_price numeric(19,4) NOT NULL,
  discount numeric(19,4) NOT NULL,
  tax numeric(19,4) NOT NULL,
  CHECK (qty>0 AND unit_price>=0 AND discount BETWEEN 0 AND qty*unit_price AND tax>=0)
);
ALTER TABLE order_line ENABLE ROW LEVEL SECURITY;
ALTER TABLE order_line FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON order_line USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE reservation (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  line_id uuid NOT NULL,
  FOREIGN KEY (tenant_id,line_id) REFERENCES order_line(tenant_id,id),
  bin uuid NOT NULL,
  FOREIGN KEY (tenant_id,bin) REFERENCES bin(tenant_id,id),
  qty numeric(18,4) NOT NULL,
  expires_at timestamptz NOT NULL,
  status text NOT NULL
);
ALTER TABLE reservation ENABLE ROW LEVEL SECURITY;
ALTER TABLE reservation FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON reservation USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE invoice (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  order_id uuid NOT NULL,
  FOREIGN KEY (tenant_id,order_id) REFERENCES sales_order(tenant_id,id),
  number text NOT NULL,
  UNIQUE (tenant_id,number),
  total numeric(19,4) NOT NULL,
  status text NOT NULL,
  issued_at timestamptz NOT NULL
);
ALTER TABLE invoice ENABLE ROW LEVEL SECURITY;
ALTER TABLE invoice FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON invoice USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE payment (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  invoice uuid NOT NULL,
  FOREIGN KEY (tenant_id,invoice) REFERENCES invoice(tenant_id,id),
  method text NOT NULL,
  amount numeric(19,4) NOT NULL,
  provider_ref text NOT NULL,
  UNIQUE (tenant_id,provider_ref),
  status text NOT NULL,
  paid_at timestamptz NOT NULL
);
ALTER TABLE payment ENABLE ROW LEVEL SECURITY;
ALTER TABLE payment FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON payment USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE return_note (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  invoice uuid,
  FOREIGN KEY (tenant_id,invoice) REFERENCES invoice(tenant_id,id),
  receipt uuid,
  FOREIGN KEY (tenant_id,receipt) REFERENCES receipt(tenant_id,id),
  reason text NOT NULL,
  status text NOT NULL,
  number text NOT NULL,
  UNIQUE (tenant_id,number),
  CHECK (num_nonnulls(invoice,receipt)=1)
);
ALTER TABLE return_note ENABLE ROW LEVEL SECURITY;
ALTER TABLE return_note FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON return_note USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE return_line (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  note uuid NOT NULL,
  FOREIGN KEY (tenant_id,note) REFERENCES return_note(tenant_id,id),
  item uuid,
  FOREIGN KEY (tenant_id,item) REFERENCES order_line(tenant_id,id),
  batch uuid,
  FOREIGN KEY (tenant_id,batch) REFERENCES batch(tenant_id,id),
  qty numeric(18,4) NOT NULL,
  amount numeric(19,4) NOT NULL,
  CHECK (num_nonnulls(item,batch)=1 AND qty>0)
);
ALTER TABLE return_line ENABLE ROW LEVEL SECURITY;
ALTER TABLE return_line FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON return_line USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE courier (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  party uuid NOT NULL,
  FOREIGN KEY (tenant_id,party) REFERENCES party(tenant_id,id),
  method text NOT NULL,
  status text NOT NULL
);
ALTER TABLE courier ENABLE ROW LEVEL SECURITY;
ALTER TABLE courier FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON courier USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE shipping_rate (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  courier uuid NOT NULL,
  FOREIGN KEY (tenant_id,courier) REFERENCES courier(tenant_id,id),
  zone text NOT NULL,
  first_kg numeric(19,4) NOT NULL,
  extra_kg numeric(19,4) NOT NULL
);
ALTER TABLE shipping_rate ENABLE ROW LEVEL SECURITY;
ALTER TABLE shipping_rate FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON shipping_rate USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE shipment (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  order_id uuid NOT NULL,
  FOREIGN KEY (tenant_id,order_id) REFERENCES sales_order(tenant_id,id),
  courier uuid,
  FOREIGN KEY (tenant_id,courier) REFERENCES courier(tenant_id,id),
  tracking_ref text,
  status text NOT NULL,
  changed_at timestamptz NOT NULL
);
ALTER TABLE shipment ENABLE ROW LEVEL SECURITY;
ALTER TABLE shipment FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON shipment USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE shipment_line (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  shipment uuid NOT NULL,
  FOREIGN KEY (tenant_id,shipment) REFERENCES shipment(tenant_id,id),
  item uuid NOT NULL,
  FOREIGN KEY (tenant_id,item) REFERENCES order_line(tenant_id,id),
  qty numeric(18,4) NOT NULL
);
ALTER TABLE shipment_line ENABLE ROW LEVEL SECURITY;
ALTER TABLE shipment_line FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON shipment_line USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE shipment_event (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  shipment uuid NOT NULL,
  FOREIGN KEY (tenant_id,shipment) REFERENCES shipment(tenant_id,id),
  state text NOT NULL,
  occurred_at timestamptz NOT NULL,
  actor_ref text NOT NULL
);
ALTER TABLE shipment_event ENABLE ROW LEVEL SECURITY;
ALTER TABLE shipment_event FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON shipment_event USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE cash_shift (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  outlet uuid NOT NULL,
  FOREIGN KEY (tenant_id,outlet) REFERENCES outlet(tenant_id,id),
  staff uuid NOT NULL,
  FOREIGN KEY (tenant_id,staff) REFERENCES staff(tenant_id,id),
  opened_at timestamptz NOT NULL,
  closed_at timestamptz,
  opening numeric(19,4) NOT NULL,
  actual numeric(19,4)
);
ALTER TABLE cash_shift ENABLE ROW LEVEL SECURITY;
ALTER TABLE cash_shift FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON cash_shift USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE cash_event (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  shift uuid NOT NULL,
  FOREIGN KEY (tenant_id,shift) REFERENCES cash_shift(tenant_id,id),
  kind text NOT NULL,
  amount numeric(19,4) NOT NULL,
  ref text NOT NULL,
  UNIQUE (tenant_id,ref)
);
ALTER TABLE cash_event ENABLE ROW LEVEL SECURITY;
ALTER TABLE cash_event FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON cash_event USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE ledger_account (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  code text NOT NULL,
  UNIQUE (tenant_id,code),
  name text NOT NULL,
  kind text NOT NULL,
  currency text NOT NULL
);
ALTER TABLE ledger_account ENABLE ROW LEVEL SECURITY;
ALTER TABLE ledger_account FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON ledger_account USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE journal (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  outlet uuid NOT NULL,
  FOREIGN KEY (tenant_id,outlet) REFERENCES outlet(tenant_id,id),
  source_ref text NOT NULL,
  UNIQUE (tenant_id,source_ref),
  status text NOT NULL,
  posted_at timestamptz
);
ALTER TABLE journal ENABLE ROW LEVEL SECURITY;
ALTER TABLE journal FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON journal USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE posting (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  journal uuid NOT NULL,
  FOREIGN KEY (tenant_id,journal) REFERENCES journal(tenant_id,id),
  account uuid NOT NULL,
  FOREIGN KEY (tenant_id,account) REFERENCES ledger_account(tenant_id,id),
  party uuid,
  FOREIGN KEY (tenant_id,party) REFERENCES party(tenant_id,id),
  debit numeric(19,4) NOT NULL,
  credit numeric(19,4) NOT NULL,
  CHECK (debit>=0 AND credit>=0 AND ((debit>0) <> (credit>0)))
);
ALTER TABLE posting ENABLE ROW LEVEL SECURITY;
ALTER TABLE posting FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON posting USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE bill (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  supplier uuid NOT NULL,
  FOREIGN KEY (tenant_id,supplier) REFERENCES party(tenant_id,id),
  number text NOT NULL,
  UNIQUE (tenant_id,number),
  total numeric(19,4) NOT NULL,
  due_at date NOT NULL,
  status text NOT NULL
);
ALTER TABLE bill ENABLE ROW LEVEL SECURITY;
ALTER TABLE bill FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON bill USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE settlement (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  party uuid NOT NULL,
  FOREIGN KEY (tenant_id,party) REFERENCES party(tenant_id,id),
  amount numeric(19,4) NOT NULL,
  method text NOT NULL,
  reference text NOT NULL,
  UNIQUE (tenant_id,reference),
  occurred_at timestamptz NOT NULL
);
ALTER TABLE settlement ENABLE ROW LEVEL SECURITY;
ALTER TABLE settlement FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON settlement USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE allocation (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  settlement uuid NOT NULL,
  FOREIGN KEY (tenant_id,settlement) REFERENCES settlement(tenant_id,id),
  bill uuid,
  FOREIGN KEY (tenant_id,bill) REFERENCES bill(tenant_id,id),
  invoice uuid,
  FOREIGN KEY (tenant_id,invoice) REFERENCES invoice(tenant_id,id),
  amount numeric(19,4) NOT NULL,
  CHECK (num_nonnulls(bill,invoice)=1 AND amount>0)
);
ALTER TABLE allocation ENABLE ROW LEVEL SECURITY;
ALTER TABLE allocation FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON allocation USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE cost_sheet (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  sku uuid,
  FOREIGN KEY (tenant_id,sku) REFERENCES sku(tenant_id,id),
  template_name text NOT NULL,
  inputs jsonb NOT NULL,
  output_qty numeric(18,4) NOT NULL,
  total_cost numeric(19,4) NOT NULL
);
ALTER TABLE cost_sheet ENABLE ROW LEVEL SECURITY;
ALTER TABLE cost_sheet FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON cost_sheet USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE survey (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  title text NOT NULL,
  questions jsonb NOT NULL,
  status text NOT NULL
);
ALTER TABLE survey ENABLE ROW LEVEL SECURITY;
ALTER TABLE survey FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON survey USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE response (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  survey uuid NOT NULL,
  FOREIGN KEY (tenant_id,survey) REFERENCES survey(tenant_id,id),
  customer uuid,
  FOREIGN KEY (tenant_id,customer) REFERENCES party(tenant_id,id),
  answers jsonb NOT NULL,
  submitted_at timestamptz NOT NULL
);
ALTER TABLE response ENABLE ROW LEVEL SECURITY;
ALTER TABLE response FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON response USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE integration (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  provider text NOT NULL,
  config jsonb NOT NULL,
  secret_ref text,
  status text NOT NULL
);
ALTER TABLE integration ENABLE ROW LEVEL SECURITY;
ALTER TABLE integration FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON integration USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE mapping (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  integration uuid NOT NULL,
  FOREIGN KEY (tenant_id,integration) REFERENCES integration(tenant_id,id),
  sku uuid NOT NULL,
  FOREIGN KEY (tenant_id,sku) REFERENCES sku(tenant_id,id),
  remote_id text NOT NULL,
  sync_status text NOT NULL,
  UNIQUE (tenant_id,integration,remote_id)
);
ALTER TABLE mapping ENABLE ROW LEVEL SECURITY;
ALTER TABLE mapping FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON mapping USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE payout (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  integration uuid NOT NULL,
  FOREIGN KEY (tenant_id,integration) REFERENCES integration(tenant_id,id),
  order_id uuid NOT NULL,
  FOREIGN KEY (tenant_id,order_id) REFERENCES sales_order(tenant_id,id),
  remote_ref text NOT NULL,
  UNIQUE (tenant_id,remote_ref),
  gross numeric(19,4) NOT NULL,
  fees numeric(19,4) NOT NULL,
  refund numeric(19,4) NOT NULL,
  net numeric(19,4) NOT NULL
);
ALTER TABLE payout ENABLE ROW LEVEL SECURITY;
ALTER TABLE payout FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON payout USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE approval (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  requester_ref text NOT NULL,
  reviewer_ref text,
  target_ref text NOT NULL,
  status text NOT NULL,
  reason text,
  CHECK (reviewer_ref IS NULL OR requester_ref<>reviewer_ref)
);
ALTER TABLE approval ENABLE ROW LEVEL SECURITY;
ALTER TABLE approval FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON approval USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE notification (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  recipient_ref text NOT NULL,
  channel text NOT NULL,
  template_name text NOT NULL,
  scheduled_at timestamptz NOT NULL,
  status text NOT NULL
);
ALTER TABLE notification ENABLE ROW LEVEL SECURITY;
ALTER TABLE notification FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON notification USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE report_definition (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  kind text NOT NULL,
  title text NOT NULL,
  definition jsonb NOT NULL,
  owner_ref text NOT NULL
);
ALTER TABLE report_definition ENABLE ROW LEVEL SECURITY;
ALTER TABLE report_definition FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON report_definition USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE preference (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  scope_ref text NOT NULL,
  setting text NOT NULL,
  payload jsonb NOT NULL
);
ALTER TABLE preference ENABLE ROW LEVEL SECURITY;
ALTER TABLE preference FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON preference USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE outbox (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  topic text NOT NULL,
  dedupe_key text NOT NULL,
  UNIQUE (tenant_id,dedupe_key),
  payload jsonb NOT NULL,
  status text NOT NULL,
  attempts integer NOT NULL
);
ALTER TABLE outbox ENABLE ROW LEVEL SECURITY;
ALTER TABLE outbox FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON outbox USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE TABLE command_log (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenant(id),
  UNIQUE (tenant_id,id),
  actor_ref text NOT NULL,
  request_key text NOT NULL,
  UNIQUE (tenant_id,request_key),
  payload_digest text NOT NULL,
  result_ref text NOT NULL,
  created_at timestamptz NOT NULL
);
ALTER TABLE command_log ENABLE ROW LEVEL SECURITY;
ALTER TABLE command_log FORCE ROW LEVEL SECURITY;
CREATE POLICY isolation ON command_log USING (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid) WITH CHECK (tenant_id = NULLIF(current_setting('app.tenant_id',true),'')::uuid);
CREATE INDEX ON stock_event(tenant_id,bin,sku,occurred_at);
CREATE INDEX ON sales_order(tenant_id,outlet,placed_at);
CREATE INDEX ON order_line(tenant_id,order_id);
CREATE INDEX ON shipment(tenant_id,status,changed_at);
CREATE INDEX ON payment(tenant_id,invoice);
CREATE INDEX ON posting(tenant_id,journal);
CREATE INDEX ON audit_event(tenant_id,occurred_at);
CREATE INDEX ON notification(tenant_id,status,scheduled_at);
CREATE INDEX ON outbox(tenant_id,status);
CREATE INDEX ON reservation(tenant_id,bin,status);
CREATE INDEX ON invoice(tenant_id,order_id);
COMMIT;
