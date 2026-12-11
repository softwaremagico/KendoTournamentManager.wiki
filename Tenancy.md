# Tenancy and organizations

Version 3.6.0 supports multiple independent organizations in one Kendo Tournament Manager installation. An organization is called a **tenant**.

Each tenant has its own users, clubs, participants, tournaments, teams, fights, results, statistics and uploaded images. Everything the application creates belongs to exactly one tenant, and no tenant can read or modify another tenant's records.

The feature is enabled with `enable.tenancy=true`, which is the default. With `enable.tenancy=false`, the whole installation uses the single `Default` organization and organization management is not available.

## First access

On an empty installation, the first successful login creates the `Default` organization and an account with the `SUPER_ADMIN` role. If an active organization already exists but there are no users, the first account is instead added to that existing organization. In both cases, the first account is a `SUPER_ADMIN`.

`SUPER_ADMIN` includes every permission available to `ADMIN`, plus platform-level organization management.

## Logging in and changing organization

Users do not select an organization on the login page. The application opens the organization last used by that user.

If the account is available in more than one organization, open the profile menu in the upper-right corner and select an organization from the **Organization** list. The selection immediately refreshes the session and becomes the organization used on the next login.

The selector is not shown when the user only has one available organization.

## Users and organizations

An `ADMIN` or `SUPER_ADMIN` creates users for the organization currently selected in their session. New users are therefore initially associated with that organization and start there when they first log in.

An account is global and can be assigned to several organizations. Its password, profile data and roles are stored once; only the account-to-organization memberships vary. Each assigned organization becomes available from the profile menu after the user has authenticated.

## Organization administration

Only `SUPER_ADMIN` users can manage organizations. Open **Administration -> Tenants** to:

- Create an organization and its first `ADMIN` user.
- Rename an organization or enable or disable it.
- Delete an organization.

To create an organization, enter its name and the credentials of its first administrator:

<img src="./images/OrganizationCreation.gif" width="800" alt="Creating an organization and its administrator">

> 🎬 **GIF walkthrough:** Open **Administration → Tenants**, click **Add**, enter the organization name and its first administrator's credentials and details, and click **Create tenant**.

### Organization table icons

Select exactly one organization for all actions except Add. See [table controls](./Controls#tables) for common controls.

| Icon | Action |
|---|---|
| <img src="./icons/plus.svg" width="24" alt="Add"> | Create an organization and its first administrator. |
| <img src="./icons/edit.svg" width="24" alt="Edit"> | Rename or enable/disable the selected organization. |
| <img src="./icons/user-add.svg" width="24" alt="Users"> | Open the organization's user membership table. |
| <img src="./icons/minus.svg" width="24" alt="Delete"> | Delete the selected organization after confirmation; observe the restrictions and warning below. |

In the membership table, select users and use <img src="./icons/user-add.svg" width="24" alt="Assign">
to assign them, or <img src="./icons/user-remove.svg" width="24" alt="Unassign"> to remove their membership.

For example, to give an existing account access to another organization:

<img src="./images/OrganizationUsers.gif" width="800" alt="Assigning an existing user to an organization">

> 🎬 **GIF walkthrough:** Select the organization, open **Users**, select the existing account and click **Assign**. The check mark in the **Assigned** column confirms the membership.

Deactivating a tenant prevents new logins and rejects requests made with existing tokens, but retains its data so it can be reactivated later.

Deleting an organization permanently removes its tournaments, clubs, participants, fights, teams, statistics, images and every other organization-scoped record, then removes the tenant registration itself. User memberships in that organization are removed. A global account that belongs to another organization is preserved; an account that belonged only to the deleted organization is removed. This action cannot be undone; make a verified database backup first.

The reserved `Default` organization cannot be deleted.

## Disabling tenancy

A single-organization installation can disable tenancy with:

```properties
enable.tenancy=false
```

In the Docker `.env` file this is the `enable_tenancy` variable. All users then work in `Default`; the organization selector and **Administration -> Tenants** are hidden.

## Guest access and QR codes

Guest access through a tournament QR code remains tenant-safe. The backend derives the tenant from the referenced tournament; QR payloads and browser requests do not select a tenant themselves.

## Upgrading existing installations

The 3.6.0 migration moves all data from an existing single-tenant installation into `Default` (tenant ID `1`). Follow the backup and migration procedure in [Updating Versions: 3.5.x to 3.6.0](./Versions#from-35x-to-360).
