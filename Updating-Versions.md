# Updating Versions

## Overview

The backend uses Hibernate with `ddl-auto=update`, which automatically applies non-destructive schema changes (new
columns, new tables) on startup. **You do not need to run manual migration scripts for most upgrades.**

Manual intervention is only required when a release introduces **breaking changes** to the database structure — such as
column type changes, renamed columns, or constraint modifications. Those cases are documented below.

> **Tip:** Always back up your database before updating to a new version.

> **Tip:** For Docker deployments, updating is as simple as pulling the new image and restarting the stack:
> ```bash
> docker-compose pull && docker-compose up -d
> ```

---

# From 3.5.x to 3.6.0

Version 3.6.0 introduces tenancy. Existing data must be assigned to the initial `Default` organization before starting
the new version. User accounts become global: a user is stored once and its organization access is stored separately in
the `user_tenants` relationship table. The migration also stores the last organization used by each account.

> **Warning:** Stop the backend before running this migration and create a verified database backup. The MySQL script
> changes keys and constraints and MySQL commits DDL statements implicitly.

See [Tenancy and organizations](./Tenancy) for the user-facing organization workflow.

## MySQL 8.0.29 or newer

1. Obtain the script from the **same 3.6.0 release** that you will deploy. Do not use a script from a later branch or
release:

```bash
curl -LO https://raw.githubusercontent.com/softwaremagico/KendoTournamentManager/main/documents/migrations/3.6.0-tenancy-mysql.sql
```

2. Run it against the application database. Replace the values in angle brackets:

```bash
mysql --host=<host> --port=<port> --user=<user> --password <database> < 3.6.0-tenancy-mysql.sql
```

3. Confirm that the query printed by the script, `legacy_tenant_id_must_be_1`, returns `1`. Do not start the upgraded
backend if it does not.

4. Start version 3.6.0 of the backend.

The script performs the following irreversible changes:

- Creates or renames the reserved `Default` organization and verifies that its ID is `1`.
- Adds `tenant_id` and tenant-local constraints to tournament data: clubs, participants, tournaments, teams, groups,
  fights, scores, images, roles and related records.
- Creates `user_tenants(authenticated_user_id, tenant_id)`. It assigns every existing user account to `Default`.
- Keeps `authenticated_users` as a global account table. It does **not** add `tenant_id` to this table.
- Adds `authenticated_users.last_tenant_id` and initializes it to `Default`.
- Requires usernames to be globally unique, because one account can belong to several organizations.

Before running the migration, check for duplicate usernames. If the query returns any row, resolve those duplicates
before continuing:

```sql
SELECT username_hash, COUNT(*)
FROM authenticated_users
GROUP BY username_hash
HAVING COUNT(*) > 1;
```

After the migration, a user can be assigned to additional organizations from **Administration -> Tenants** without
duplicating its password, profile or roles.

## PostgreSQL

For PostgreSQL 14 or newer, use the equivalent
[`3.6.0-tenancy-postgresql.sql`](https://raw.githubusercontent.com/softwaremagico/KendoTournamentManager/main/documents/migrations/3.6.0-tenancy-postgresql.sql)
script.

# From 2.14.1 to 2.14.2

Guidance for upgrading from version 2.14.1 to 2.14.2:

Changes have been made to the database encryption, resulting in modifications to certain column types in the database
structure.
If you are currently using a version older than 2.14.2, make sure to update the following columns:

### Database

**Table 'duels'**

`startedAt` has type timestamp.

`finishedAt` has type Date.

**Table 'fights'**

`shiaijo` is now a number.

`level` is now a number.

**Table 'groups'**

`shiaijo` is now a number.

`number_of_winners` is now a number.

**Table 'tournament_groups_links'**

`winner_index` is now a number.

**Table 'tournaments'**

`locked` is now a boolean.

**All Tables**

`createdAt` has type timestamp.

`updatedAt` has type timestamp.

An example of a script for migrating from `2.14.1` to `2.14.2` on a PostgreSQL database can be
found [here](https://raw.githubusercontent.com/softwaremagico/KendoTournamentManager/main/docker/2.14.1_to_2.14.2.postgres).

### Users

The login process for users has been updated, requiring new data.
To update the system, all users in the `authenticated_users` table need to be removed, along with their associated roles
in the `authenticated_user_roles` table.
Users can then be re-added using the frontend following the instructions provided at this
link: [First Access Instructions](./First-access).

# From 2.14.X to 2.15.0

New properties for a tournament must be included:

```               
alter table public.tournament_extra_properties
    drop constraint tournament_extra_properties_property_key_check;

alter table public.tournament_extra_properties
    add constraint tournament_extra_properties_property_key_check
        check ((property_key)::text = ANY
               (ARRAY [('MAXIMIZE_FIGHTS'::character varying)::text, ('AVOID_DUPLICATES'::character varying)::text, ('KING_INDEX'::character varying)::text, ('KING_DRAW_RESOLUTION'::character varying)::text, ('DIPLOMA_NAME_HEIGHT'::character varying)::text, ('NUMBER_OF_WINNERS'::character varying)::text, ('LEAGUE_FIGHTS_ORDER_GENERATION'::character varying)::text, ('ODD_FIGHTS_RESOLVED_ASAP'::character varying)::text]));

```

# From version 2.15.X to 2.16.0

Add the constraints needed for the new tournament types:

```
alter table public.tournaments
    drop constraint tournaments_tournament_type_check;

alter table public.tournaments
    add constraint tournaments_tournament_type_check
        check ((tournament_type)::text = ANY
               (ARRAY [('CHAMPIONSHIP'::character varying)::text, ('TREE'::character varying)::text, ('LEAGUE'::character varying)::text, ('LOOP'::character varying)::text, ('CUSTOM_CHAMPIONSHIP'::character varying)::text, ('KING_OF_THE_MOUNTAIN'::character varying)::text, ('CUSTOMIZED'::character varying)::text, ('BUBBLE_SORT'::character varying)::text]));

```

# From version 2.16.0 to 2.17.0

Add the constraints needed for the new tournament types:

```
alter table public.tournaments
    drop constraint tournaments_tournament_type_check;

alter table public.tournaments
    add constraint tournaments_tournament_type_check
        check ((tournament_type)::text = ANY
               (ARRAY [('CHAMPIONSHIP'::character varying)::text, ('TREE'::character varying)::text, ('LEAGUE'::character varying)::text, ('LOOP'::character varying)::text, ('CUSTOM_CHAMPIONSHIP'::character varying)::text, ('KING_OF_THE_MOUNTAIN'::character varying)::text, ('CUSTOMIZED'::character varying)::text, ('SENBATSU'::character varying)::text, ('BUBBLE_SORT'::character varying)::text]));
               
               
alter table public.tournament_extra_properties
    drop constraint tournament_extra_properties_property_key_check;

alter table public.tournament_extra_properties
    add constraint tournament_extra_properties_property_key_check
        check ((property_key)::text = ANY
               (ARRAY [('MAXIMIZE_FIGHTS'::character varying)::text, ('AVOID_DUPLICATES'::character varying)::text, ('KING_INDEX'::character varying)::text, ('KING_DRAW_RESOLUTION'::character varying)::text, ('DIPLOMA_NAME_HEIGHT'::character varying)::text, ('NUMBER_OF_WINNERS'::character varying)::text, ('LEAGUE_FIGHTS_ORDER_GENERATION'::character varying)::text, ('ODD_FIGHTS_RESOLVED_ASAP'::character varying)::text, ('SENBATSU_CHALLENGE_DISTANCE'::character varying)::text]));

```

# From version 3.4.0 to 3.5.0

Add the constraints needed for the new tournament Swiss tournament:

```
alter table public.tournaments
    drop constraint tournaments_tournament_type_check;

alter table public.tournaments
    add constraint tournaments_tournament_type_check
        check ((tournament_type)::text = ANY
               (ARRAY [('CHAMPIONSHIP'::character varying)::text, ('TREE'::character varying)::text, ('LEAGUE'::character varying)::text, ('LOOP'::character varying)::text, ('CUSTOM_CHAMPIONSHIP'::character varying)::text, ('KING_OF_THE_MOUNTAIN'::character varying)::text, ('CUSTOMIZED'::character varying)::text, ('SENBATSU'::character varying)::text, ('BUBBLE_SORT'::character varying)::text, ('SWISS'::character varying)::text]));
               

alter table public.tournament_extra_properties
    drop constraint tournament_extra_properties_property_key_check;

alter table public.tournament_extra_properties
    add constraint tournament_extra_properties_property_key_check
        check ((property_key)::text = ANY
               (ARRAY [('MAXIMIZE_FIGHTS'::character varying)::text, ('AVOID_DUPLICATES'::character varying)::text, ('KING_INDEX'::character varying)::text, ('KING_DRAW_RESOLUTION'::character varying)::text, ('DIPLOMA_NAME_HEIGHT'::character varying)::text, ('NUMBER_OF_WINNERS'::character varying)::text, ('LEAGUE_FIGHTS_ORDER_GENERATION'::character varying)::text, ('ODD_FIGHTS_RESOLVED_ASAP'::character varying)::text, ('SENBATSU_CHALLENGE_DISTANCE'::character varying)::text, ('SWISS_ROUNDS'::character varying)::text, ('SWISS_TIE_BREAK_RULE'::character varying)::text, ('SWISS_AVOID_REPEATED_PAIRINGS'::character varying)::text]));

```
