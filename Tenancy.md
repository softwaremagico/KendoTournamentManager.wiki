# Tenancy

Version 3.6.0 supports multiple independent organizations in one Kendo
Tournament Manager installation. An organization is called a **tenant**.

## What a tenant is

Each tenant has its own users, clubs, participants, tournaments, teams,
fights, results, statistics and uploaded images. Everything the application
creates belongs to exactly one tenant, and no tenant can read or modify
another tenant's records.

The same club name, participant ID card, tournament name or username can be
used by different tenants when their tenant-local uniqueness rules allow it.

## Roles

`ADMIN` users administer users and tournament data within their own tenant.
They cannot view or administer other organizations.

`SUPER_ADMIN` is the platform role. Only a `SUPER_ADMIN` can create, rename,
activate or deactivate tenants, and can delete a tenant's data. Tenant
administrators cannot assign the `SUPER_ADMIN` role and never see other
organizations. The `SUPER_ADMIN` account itself belongs to the `Legacy
organization`, but it manages the platform, not that organization's data.

## Creating your first organization (step by step)

### Step 1 — Get a platform administrator

Tenants can only be created by a `SUPER_ADMIN`. There are two ways to obtain one:

- **With default data** (`database_populate_default_data=always`): the default
  administrator (`admin@test.com` / `asd123`) is created with the
  `SUPER_ADMIN` role inside the `Legacy organization`. Log in with those
  credentials — they are the platform administrator. **Change them
  immediately** after the first login.
- **Without default data** (`database_populate_default_data=never`): set both
  settings in the deployment environment before the first startup and start
  the application once:

  ```properties
  bootstrap.super-admin.username=platform-admin@example.com
  bootstrap.super-admin.password=<strong-unique-password>
  ```

  The application then creates the `SUPER_ADMIN` account inside the `Legacy
  organization`. The bootstrap is skipped when either setting is missing or a
  `SUPER_ADMIN` already exists, so the settings must be removed after the
  account has been created.

For an existing installation upgraded to 3.6.0, use the bootstrap settings
above once after the manual migration (no default data is created in that
case). See
[Updating Versions: 3.5.0 to 3.6.0](./Updating-Versions#from-version-350-to-360).

### Step 2 — Log in with the platform administrator

Use the credentials from Step 1 at the login screen. Because only one active
tenant exists at this point (`Legacy organization`), it is selected
automatically and no organization selector is shown.

### Step 3 — Open Administration → Tenants

In the main menu go to **Administration → Tenants** (URL
`/administration/tenants`). This section is only visible to `SUPER_ADMIN`
users; tenant administrators see a "no permission" message instead.

### Step 4 — Fill in the creation form

The screen has a **Create tenant** form with the following fields:

| Field | Required | Description |
|-------|----------|-------------|
| Tenant | Yes | Name of the new organization. It is shown in the login screen and must be unique among active tenants. |
| Administrator username | Yes | Email of the first administrator of the new tenant. |
| Password | Yes | Password of that administrator. It must contain at least one uppercase letter, one lowercase letter, one digit and be at least seven characters long. |
| Name | No | First name of the administrator. |
| Last name | No | Surname of the administrator. |

Press **Create tenant**. If a tenant with the same name is already active, the
creation is rejected.

### Step 5 — What happens on creation

Creating a tenant does two things at once:

1. It creates the new organization.
2. It creates the organization's **first `ADMIN` user** with the credentials
   typed in the form.

The backend performs both operations inside the new tenant, so the new
administrator can log in immediately.

### Step 6 — Hand the organization over

Give the credentials from Step 4 to the new organization. Its administrator
logs in normally, selects the newer organization and starts registering its
own users (from **Registry → Users**), clubs, participants and tournaments.
Everything created from that moment on belongs to their tenant only.

Repeat Steps 3 to 5 for every additional organization you want to onboard.

## Logging in

### Single active tenant (auto-selection)

If the platform has exactly one active tenant, the login screen contains no
organization selector: the tenant is chosen automatically and the user only
enters username and password.

### Multiple active tenants (manual selection)

If there is more than one active tenant, a tenant selector appears on the
login screen. The selected organization is remembered by the browser and
pre-selected on the next login, but it can be changed at any time.

The selection is only relevant for the login request. All subsequent requests
are authenticated with the tenant embedded in the token, so there is nothing
to switch afterwards. Do not try to switch organization by editing browser
storage, a URL parameter or a WebSocket topic; the backend rejects
cross-tenant access.

### No active tenant

If no tenant is active, logging in is impossible until a `SUPER_ADMIN`
activates an existing tenant or creates a new one.

## Managing organizations

From **Administration → Tenants**, `SUPER_ADMIN` users see a table with all
tenants. Each row has an editable **Tenant** name, an **Active** checkbox and
a **Save** button.

### Renaming a tenant

Edit the tenant name in the row and press **Save**. The active-tenant names
shown in the login screen are updated immediately.

### Deactivating a tenant

Uncheck the **Active** box and press **Save**. Deactivation:

- prevents new logins for that tenant,
- rejects requests made with existing tokens,
- prevents new WebSocket subscriptions for that tenant.

Existing data is retained, so the tenant can be reactivated later by checking
the box again and saving.

### Deleting a tenant's data

There is no mass-deletion button in the user interface. A `SUPER_ADMIN` can
remove all data of an organization through the REST API:

```
DELETE /auth/tenants/{tenantId}/data
```

This removes every user, club, participant, tournament, team, fight, result,
statistics and uploaded image of that tenant (including join tables), while
**keeping the tenant registration** so the organization can be reused or
reactivated. It never touches data of other tenants. This operation cannot be
undone; use it only after a full backup.

## REST API reference

The tenant endpoints used by integrations and by the web frontend are
documented in the [REST API Reference](./REST-API-Reference#authentication-and-users),
section *Authentication and users → Tenants (organizations)*.

## Disabling tenancy

A single-organization installation can disable tenancy entirely with:

```properties
enable.tenancy=false
```

In the Docker `.env` file this is the `enable_tenancy` variable:

```properties
enable_tenancy=false
```

When tenancy is disabled:

- every login is accepted against the **Legacy organization** whatever tenant name
  is requested, so the login-screen selector never appears,
- `/auth/public/tenants` always reports `["Legacy organization"]`,
- the **Administration → Tenants** menu is hidden in the web interface,
- all `SUPER_ADMIN` tenant endpoints (`GET/POST /auth/tenants`,
  `PATCH /auth/tenants/{id}`, `DELETE /auth/tenants/{id}/data`) return `404`.

The front-end learns about this mode through `GET /info/app-config`
(`{"tenancyEnabled": false}`).

## Guest access and QR codes

Guest access through a tournament QR code remains tenant-safe. The backend
derives the tenant from the referenced tournament; QR payloads and browser
requests do not select a tenant themselves.

## Upgrading existing installations

The 3.6.0 database migration moves all data from an existing single-tenant
installation into `Legacy organization` (tenant ID `1`). Follow the complete
backup and migration procedure in
[Updating Versions: 3.5.0 to 3.6.0](./Updating-Versions#from-version-350-to-360).