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

# From version 3.5.0 to 3.6.0

Version 3.6.0 introduces [tenant isolation](./Tenancy). Every club,
participant, tournament, user and related tournament record belongs to one
organization. Upgrading an existing installation is a breaking database change
and requires a manual migration before starting version 3.6.0.

## Upgrade procedure

1. Create and verify a full database backup.
2. Stop every backend instance so that no data changes during the migration.
3. Run **one** of the scripts below against the application's database.
4. Start version 3.6.0 only after the script completes successfully.

| Database | Required version | Migration script |
| --- | --- | --- |
| PostgreSQL | 14+ | [`3.6.0-tenancy-postgresql.sql`](https://raw.githubusercontent.com/softwaremagico/KendoTournamentManager/main/documents/migrations/3.6.0-tenancy-postgresql.sql) |
| MySQL | 8.0.29+ | [`3.6.0-tenancy-mysql.sql`](https://raw.githubusercontent.com/softwaremagico/KendoTournamentManager/main/documents/migrations/3.6.0-tenancy-mysql.sql) |

The migration creates the `Legacy organization` tenant with ID `1` and assigns
all existing business records to it. It also replaces the affected global
uniqueness constraints with tenant-local constraints, allowing different
organizations to reuse club, participant, tournament and user names.

> **Important:** The scripts are for a single upgrade only. Do not run either
> script against a database that has already been migrated to 3.6.0.

> **MySQL:** MySQL commits DDL statements implicitly. If the migration fails,
> restore the verified backup instead of attempting to rerun a partially
> completed script. Before proceeding, the script displays the ID assigned to
> `Legacy organization`; stop if it is not `1`.

## First platform administrator

After the migration and first 3.6.0 startup, create the initial platform
administrator by supplying both settings once in the deployment environment:

```properties
bootstrap.super-admin.username=platform-admin@example.com
bootstrap.super-admin.password=<strong-unique-password>
```

Remove both settings after the account has been created. The bootstrap is
skipped when either setting is missing or a `SUPER_ADMIN` already exists.

## New installations

No manual migration is necessary for a brand new, empty installation. The
application creates `Legacy organization` automatically. If an existing
database contains users, clubs or tournaments but does not contain tenants,
startup is blocked until the manual migration has been applied.

See [Tenancy](./Tenancy) for organization administration, role behavior and
tenant isolation details.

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

# From version 3.5.0 to 3.6.0

Version 3.6.0 introduces [tenant isolation](./Tenancy). Every club,
participant, tournament, user and related tournament record belongs to one
organization. Upgrading an existing installation is a breaking database change
and requires a manual migration before starting version 3.6.0.

## Upgrade procedure

1. Create and verify a full database backup.
2. Stop every backend instance so that no data changes during the migration.
3. Run **one** of the scripts below against the application's database.
4. Start version 3.6.0 only after the script completes successfully.

| Database | Required version | Migration script |
| --- | --- | --- |
| PostgreSQL | 14+ | [`3.6.0-tenancy-postgresql.sql`](https://raw.githubusercontent.com/softwaremagico/KendoTournamentManager/main/documents/migrations/3.6.0-tenancy-postgresql.sql) |
| MySQL | 8.0.29+ | [`3.6.0-tenancy-mysql.sql`](https://raw.githubusercontent.com/softwaremagico/KendoTournamentManager/main/documents/migrations/3.6.0-tenancy-mysql.sql) |

The migration creates the `Legacy organization` tenant with ID `1` and assigns
all existing business records to it. It also replaces the affected global
uniqueness constraints with tenant-local constraints, allowing different
organizations to reuse club, participant, tournament and user names.

> **Important:** The scripts are for a single upgrade only. Do not run either
> script against a database that has already been migrated to 3.6.0.

> **MySQL:** MySQL commits DDL statements implicitly. If the migration fails,
> restore the verified backup instead of attempting to rerun a partially
> completed script. Before proceeding, the script displays the ID assigned to
> `Legacy organization`; stop if it is not `1`.

## First platform administrator

After the migration and first 3.6.0 startup, create the initial platform
administrator by supplying both settings once in the deployment environment:

```properties
bootstrap.super-admin.username=platform-admin@example.com
bootstrap.super-admin.password=<strong-unique-password>
```

Remove both settings after the account has been created. The bootstrap is
skipped when either setting is missing or a `SUPER_ADMIN` already exists.

## New installations

No manual migration is necessary for a brand new, empty installation. The
application creates `Legacy organization` automatically. If an existing
database contains users, clubs or tournaments but does not contain tenants,
startup is blocked until the manual migration has been applied.

See [Tenancy](./Tenancy) for organization administration, role behavior and
tenant isolation details.
