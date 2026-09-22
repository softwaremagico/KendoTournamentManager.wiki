# Tenancy

Version 3.6.0 supports multiple independent organizations in one Kendo
Tournament Manager installation. An organization is called a **tenant**.

## Data isolation

Each tenant has its own users, clubs, participants, tournaments, teams,
fights, results, statistics and uploaded images. Data is isolated by the
backend: a user cannot read or modify records belonging to another tenant.

The same club name, participant ID card, tournament name or username can be
used by different tenants when their tenant-local uniqueness rules allow it.

The tenant is selected from the signed authentication token. Do not try to
switch organization by editing browser storage, a URL parameter or a WebSocket
topic; the backend rejects cross-tenant access.

## Roles

`ADMIN` users administer users and tournament data within their own tenant.
They cannot view or administer other organizations.

`SUPER_ADMIN` is the platform role. Only a `SUPER_ADMIN` can create, rename,
activate or deactivate tenants from **Administration / Tenants**. Tenant
administrators cannot assign the `SUPER_ADMIN` role.

## Tenant lifecycle

New tenants are created from **Administration / Tenants** by a
`SUPER_ADMIN`. Create at least one tenant administrator in the new tenant
before handing it over to the organization.

Deactivating a tenant prevents new logins, rejects requests made with existing
tokens and prevents new WebSocket subscriptions for that tenant. Existing data
is retained so the tenant can be reactivated later.

## Login behavior

If the platform has one active tenant, its organization is selected
automatically during login. If it has multiple active tenants, users choose
their organization as part of the login process. The public login endpoint
does not list all tenants.

## Guest access and QR codes

Guest access through a tournament QR code remains tenant-safe. The backend
derives the tenant from the referenced tournament; QR payloads and browser
requests do not select a tenant themselves.

## Upgrading existing installations

The 3.6.0 database migration moves all data from an existing single-tenant
installation into `Legacy organization` (tenant ID `1`). Follow the complete
backup and migration procedure in
[Updating Versions: 3.5.0 to 3.6.0](./Updating-Versions#from-version-350-to-360).
