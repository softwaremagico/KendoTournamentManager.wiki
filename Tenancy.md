# Tenancy and organizations

Tenancy separates one installation into independent organizations. Clubs, participants, tournaments, users and all
related competition data belong to exactly one organization and cannot be accessed from another one.

The feature is enabled with `enable.tenancy=true`, which is the default. With `enable.tenancy=false`, the whole
installation uses the single `Default` organization and organization management is not available.

## First access

On an empty installation, the first successful login creates the `Default` organization and an account with the
`SUPER_ADMIN` role. If an active organization already exists but there are no users, the first account is instead added
to that existing organization. In both cases, the first account is a `SUPER_ADMIN`.

`SUPER_ADMIN` includes every permission available to `ADMIN`, plus platform-level organization management.

## Logging in and changing organization

Users do not select an organization on the login page. The application opens the organization last used by that user.

If the account is available in more than one organization, open the profile menu in the upper-right corner and select
an organization from the **Organization** list. The selection immediately refreshes the session and becomes the
organization used on the next login.

The selector is not shown when the user only has one available organization.

## Users and organizations

An `ADMIN` or `SUPER_ADMIN` creates users for the organization currently selected in their session. New users are
therefore initially associated with that organization and start there when they first log in.

The same username may be assigned to accounts in several organizations. This makes that organization available from
the profile menu after the user has authenticated.

## Organization administration

Only `SUPER_ADMIN` users can manage organizations. Open **Administration -> Tenants** to:

- Create an organization and its first administrator.
- Rename an organization or enable or disable it.
- Delete an organization.

Deleting an organization permanently removes its users, tournaments, clubs, participants, fights, teams, statistics,
images and every other organization-scoped record. This action cannot be undone; make a verified database backup first.

The reserved `Default` organization cannot be deleted.
