# Access

[Handbook](../README.md) · [UI patterns](../ui.md) · [Database](../data.md)

All designs are proposals. Shared audit notes may cover adjacent pages. Only the evidence paragraph describes the reference.

## 186 · All Users

User Management · **Page** — User search.

**Proposed design** · Tenant administrator · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Identity, role, outlet scope, active, last sign-in
- Starting tables — [membership](../data.md#membership)
- Route — `/admin/access/186` · read grant `access.186.read`
- Acceptance check — Deny self-elevation and removal of the last administrator.

## 187 · New User

User Management · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Tenant administrator · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Identity, assigned outlets, role, invitation expiry
- Starting tables — [membership](../data.md#membership)
- Route — `/admin/access/187` · read grant `access.187.read`
- Acceptance check — An expired invite cannot create membership.
- Codex recommendation — Invite an identity to named outlets and show effective grants before sending. Use expiring invitations.

## 188 · All Roles

User Management · **Page** — Role modification and removal controls.

**Proposed design** · Tenant administrator · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Role, description, members, permission count, scope
- Starting tables — [membership](../data.md#membership)
- Route — `/admin/access/188` · read grant `access.188.read`
- Acceptance check — Deny self-elevation and removal of the last administrator.

## 189 · New Role

User Management · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Tenant administrator · [Entry](../ui.md#entry)

Context header / editable fields and lines / validation summary / review. Save draft separately from posting.

- Fields or columns — Role name, inherited grants, explicit denies, scope
- Starting tables — [membership](../data.md#membership)
- Route — `/admin/access/189` · read grant `access.189.read`
- Acceptance check — A user cannot grant a privilege they lack permission to delegate.
- Codex recommendation — Start from a role template and compare proposed grants to the creator's delegation scope.

## 190 · Roles Capabilities

User Management · **Page** — Default and module-specific capabilities including cashier, reporting, stock, sales, delivery, employee, customer, product, accounts, user and system groups. Effective permissions were not tested.

**Proposed design** · Tenant administrator · [Settings](../ui.md#settings)

Inherited values / scoped override / effective preview. Show a before-and-after diff and save explicitly.

- Fields or columns — Module, resource, read, create, approve, export, deny
- Starting tables — [membership](../data.md#membership)
- Route — `/admin/access/190` · read grant `access.190.read`
- Acceptance check — Deny self-elevation and removal of the last administrator.

## 191 · User Settings

User Management · **Page** — Username, email, current and repeated new password fields, outlet configuration status and save.

**Proposed design** · Account holder · [Settings](../ui.md#settings)

Inherited values / scoped override / effective preview. Show a before-and-after diff and save explicitly.

- Fields or columns — Username, email, current password, new password, confirmation
- Starting tables — [membership](../data.md#membership), [outlet](../data.md#outlet)
- Route — `/admin/access/191` · read grant `access.191.read`
- Acceptance check — Reauthenticate and revoke obsolete sessions.

## 192 · User Activity

User Management · **Page** — Time range, path, advanced search, filter, reset, replay, user, description, IP, device, timestamp, body and metadata inspection.

**Proposed design** · Tenant administrator · [List](../ui.md#list)

Filter row / paged results / details drawer. Open a record by stable identifier and preserve list position.

- Fields or columns — Actor, time, path, action, subject, masked metadata
- Starting tables — [audit_event](../data.md#audit_event)
- Route — `/admin/access/192` · read grant `access.192.read`
- Acceptance check — Display sanitized history without reissuing commands.

## 193 · User Access Codes

User Management · **Menu only** — Only the navigation label was confirmed. Validate the design with a domain owner.

**Proposed design** · Tenant administrator · [Settings](../ui.md#settings)

Inherited values / scoped override / effective preview. Show a before-and-after diff and save explicitly.

- Fields or columns — User, purpose, outlet, issued, expires, revoked
- Starting tables — [membership](../data.md#membership)
- Route — `/admin/access/193` · read grant `access.193.read`
- Acceptance check — Previously issued secrets cannot be retrieved from the list.
- Codex recommendation — Show purpose, outlet, expiry and revocation. Use one-time enrollment with separate recovery.

## 194 · Notification Settings

User Management · **Page** — Notification type, outlet and user targeting with bell, popup and browser push channels. Web order received is one event. Reload and save.

**Proposed design** · Tenant administrator · [Settings](../ui.md#settings)

Inherited values / scoped override / effective preview. Show a before-and-after diff and save explicitly.

- Fields or columns — Event, outlet, user, bell, popup, push
- Starting tables — [notification](../data.md#notification), [preference](../data.md#preference)
- Route — `/admin/access/194` · read grant `access.194.read`
- Acceptance check — Respect channel opt-out and browser permissions.
