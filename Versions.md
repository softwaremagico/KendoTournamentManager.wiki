# Versions

This page lists every released version of the Kendo Tournament Manager together with a short description of what each
release introduced. Guidance on upgrading between versions is provided in the [Updating Versions](#updating-versions)
section below.

## Version history

| Version | Description |
| --- | --- |
| v3.8.1 | Backend health-check and fight display fixes, frontend dependency security updates, and frontend test infrastructure improvements. |
| v3.8.0 | Credential-free tournament self-registration from a signed QR/link, with revocable invitations and themed registration popups. |
| v3.7.1 | Participant-privacy and database-access fixes, new query indexes and restored table layout. |
| v3.7.0 | Spring Boot 4 and Angular 22 upgrade; PostgreSQL 19/MySQL 9.7 LTS, security hardening and tournament properties in the main form. |
| v3.6.0 | Tenancy. |
| v3.5.0 | New **Swiss** tournament mode; improved test coverage and SonarCloud metrics. |
| v3.4.0 | Upgraded to Angular 21 and Java 25; improved test coverage. |
| v3.3.0 | Disabled rows in locked tournaments; improved CSV team import; 'over' state handling. |
| v3.2.3 | Added team card tooltips; fixed timer/extra-time duel duration issues. |
| v3.2.2 | Head-shot under arrest handling; dark mode improvements. |
| v3.2.1 | Mobile layout and statistics fixes; fixed team order not being stored. |
| v3.2.0 | French language; customizable championship tree; substitutes in team matches; projector banner. |
| v3.1.1 | Fixed missing role assignation for authenticated users. |
| v3.1.0 | Added banner on projector mode; disabled tournament buttons when locked. |
| v3.0.0 | Completely renewed UX using the Wizardry theme. |
| v2.19.1 | Bug fixes (team member order, QR code color); updated to JDK 21. |
| v2.19.0 | European scoring now considers points lost; disabled scoring in finished fights. |
| v2.18.0 | Federation templates and group-link checking; multiple bug fixes. |
| v2.17.9 | Session information and Docker examples; UI click and data-limit fixes. |
| v2.17.8 | External configuration support, data validation and automated release workflow. |
| v2.17.7 | Added whistle sound; tooltips for competitors in team ranking. |
| v2.17.6 | Fixed statistics, achievements and participant access; improved timer keyboard control. |
| v2.17.5 | New-version check at startup; help button; achievement totals and mobile statistics fixes. |
| v2.17.4 | 'Worst enemy' statistic; user list; menu and statistics fixes. |
| v2.17.3 | Improved dark mode. |
| v2.17.2 | New translations; timer and ranking display fixes. |
| v2.17.1 | Timer and QR-code fixes; added database update instructions. |
| v2.17.0 | Added **Senbatsu** tournament mode and its team classification. |
| v2.16.0 | Added **Dethrone the King** tournament mode; participants can access their own fights. |
| v2.15.0 | PDF improvements, arrow drawing, achievements toggle; brackets fixes. |
| v2.14.3 | Stability improvements; added fusen-gachi; wizard for King of the Mountain and Loop. |
| v2.14.2 | Improved time-based ranking and statistics; fixed data encryption issues. |
| v2.14.1 | Added affection statistic; statistics and mobile fixes. |
| v2.14.0 | WebSockets multi-device scoring; guest and participant QR access; Traefik reverse proxy. |
| v2.13.6 | More tournament duration options; scoring rules shown on table; new achievement. |
| v2.13.5 | Fight filters by shiaijo; PDF list sorting; bug fixes. |
| v2.13.4 | Stability and performance improvements. |
| v2.13.3 | Global statistics by club; ZIP export; achievements and many fixes. |
| v2.13.2 | Selectable number of winners on level-0 pools; translations; bug fixes. |
| v2.13.1 | Tournament cloning; avoid-duplicates in loops; PDF and image downloads. |
| v2.13.0 | Added the tournament brackets system. |
| v2.12.0 | Added achievements; ranking cache and better data encryption. |
| v2.11.1 | Statistics improvements (wins/draws/losses, times); ranking filters. |
| v2.11.0 | Added competitor statistics and group separation. |
| v2.10.0 | Tournament statistics view (time, score, participation). |
| v2.9.4 | Team list PDF; logout on invalid JWT; several fixes. |
| v2.9.3 | Minor bug fixes. |
| v2.9.2 | Team wizard, tournament images, custom scores, organizer role, balanced teams. |
| v2.9.1 | Added diplomas, accreditations and participant pictures. |
| v2.9.0 | Added participant photos; external timer; fight filters; king draw selector. |
| v2.8.2 | Bug fixing. |
| v2.8.1 | Non-editable (locked) tournaments. |
| v2.8.0 | Night mode. |
| v2.7.1 | Fixed King of the Mountain; duel times stored for statistics. |
| v2.7.0 | New **King of the Mountain** league mode; fight estimation. |
| v2.6.2 | Added **Loop League** and more unit tests. |
| v2.6.1 | Custom leagues. |
| v2.6.0 | Updated Docker configuration. |
| v2.5.4 | Bug fixes and improved mobile experience. |
| v2.5.3 | RBAC configuration and user CRUD. |
| v2.5.2 | Minor bug fixes. |
| v2.5.1 | User management. |
| v2.4.2 | Translations and UX improvements. |
| v2.4.1-beta | Rearranging team members, also during a fight. |
| v2.3.1-beta | Raspberry Pi Docker; swap ribbon colors and team positions. |
| v2.3.0-beta | League fight generation, score lists, PDF downloads, draw scores. |
| v2.1.1-alpha | First release of the new web version. |
| v2.1.0-alpha | Basic frontend-backend interactions. |

# Updating Versions

## Overview

The backend uses Hibernate with `ddl-auto=update`, which automatically applies non-destructive schema changes (new
columns, new tables) on startup. **You do not need to run manual migration scripts for most upgrades.**

Manual intervention is only required when a release introduces **breaking changes** to the database structure — such as
column type changes, renamed columns, or constraint modifications. Those cases are documented below.

> **Tip:** Always back up your database before updating to a new version.

> **Tip:** For Docker deployments that pull prebuilt images, after reading and completing all applicable migration
> steps and verifying your backup, pull the intended version and restart the stack:
> ```bash
> docker-compose pull && docker-compose up -d
> ```
> Check the Compose image tags first; building images locally requires the corresponding build procedure instead.
> Database major-version upgrades, including 3.7.0, require the steps below first.

---


# From 3.7.1 to 3.8.0

Version 3.8.0 introduces credential-free tournament self-registration. The release adds a revocable registration
version, public-registration metadata on roles, the registration review history, and an indexed unique identity hash for
participants. A manual migration is required before the first 3.8.0 start.

1. Back up and verify the database, then stop the application.
2. Run these scripts for your database engine **in the listed order**:

   | Order | PostgreSQL 14+ | MySQL 8.0.29+ |
   |-------|----------------|---------------|
   | 1 | [`3.8.0-self-registration-postgresql.sql`](https://raw.githubusercontent.com/softwaremagico/KendoTournamentManager/main/documents/migrations/3.8.0-self-registration-postgresql.sql) | [`3.8.0-self-registration-mysql.sql`](https://raw.githubusercontent.com/softwaremagico/KendoTournamentManager/main/documents/migrations/3.8.0-self-registration-mysql.sql) |
   | 2 | [`3.8.0-registration-review-postgresql.sql`](https://raw.githubusercontent.com/softwaremagico/KendoTournamentManager/main/documents/migrations/3.8.0-registration-review-postgresql.sql) | [`3.8.0-registration-review-mysql.sql`](https://raw.githubusercontent.com/softwaremagico/KendoTournamentManager/main/documents/migrations/3.8.0-registration-review-mysql.sql) |
   | 3 | [`3.8.0-participant-id-hash-postgresql.sql`](https://raw.githubusercontent.com/softwaremagico/KendoTournamentManager/main/documents/migrations/3.8.0-participant-id-hash-postgresql.sql) | [`3.8.0-participant-id-hash-mysql.sql`](https://raw.githubusercontent.com/softwaremagico/KendoTournamentManager/main/documents/migrations/3.8.0-participant-id-hash-mysql.sql) |
   | 4 | [`3.8.0-participant-id-unique-postgresql.sql`](https://raw.githubusercontent.com/softwaremagico/KendoTournamentManager/main/documents/migrations/3.8.0-participant-id-unique-postgresql.sql) | [`3.8.0-participant-id-unique-mysql.sql`](https://raw.githubusercontent.com/softwaremagico/KendoTournamentManager/main/documents/migrations/3.8.0-participant-id-unique-mysql.sql) |
   | 5 | [`3.8.0-guest-invitation-postgresql.sql`](https://raw.githubusercontent.com/softwaremagico/KendoTournamentManager/main/documents/migrations/3.8.0-guest-invitation-postgresql.sql) | [`3.8.0-guest-invitation-mysql.sql`](https://raw.githubusercontent.com/softwaremagico/KendoTournamentManager/main/documents/migrations/3.8.0-guest-invitation-mysql.sql) |

3. Before starting 3.8.0, apply the tournament extra-property key update below when applicable.
4. Start 3.8.0. Hibernate `ddl-auto=update` completes the remaining non-destructive schema changes.

### Tournament registration team-selection property

The registration QR settings use the new `ALLOW_PARTICIPANT_TEAM_SELECTION` tournament extra-property key.
Existing databases may reject it even with `ddl-auto=update`: for example, MySQL can report
`Data truncated for column 'property_key'` if the old column is an `ENUM`. Fresh databases already
created with the new schema do not need this update. Do not remove existing enum values or reset data.

**Back up and verify the database first, stop the application, and select the correct database and
schema before running any DDL.** Test the migration against a restored copy before applying it to
production. DDL can lock the table; MySQL DDL commits implicitly and cannot be rolled back.

For MySQL, first inspect the column and any check constraints:

```sql
SELECT DATABASE();
SELECT COLUMN_TYPE, IS_NULLABLE, COLUMN_DEFAULT, CHARACTER_SET_NAME, COLLATION_NAME, COLUMN_COMMENT, EXTRA
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'tournament_extra_properties' AND COLUMN_NAME = 'property_key';
SELECT tc.CONSTRAINT_NAME, cc.CHECK_CLAUSE, tc.ENFORCED
FROM information_schema.TABLE_CONSTRAINTS tc
JOIN information_schema.CHECK_CONSTRAINTS cc
  ON cc.CONSTRAINT_SCHEMA = tc.CONSTRAINT_SCHEMA AND cc.CONSTRAINT_NAME = tc.CONSTRAINT_NAME
WHERE tc.TABLE_SCHEMA = DATABASE() AND tc.TABLE_NAME = 'tournament_extra_properties' AND tc.CONSTRAINT_TYPE = 'CHECK';
```

For the normal non-generated `ENUM` column, the following statement appends the new value to the
**existing** list, preserving its order, character set, collation, nullability, default and comment.
It is safe to rerun: if the value is already present it does not alter the column. If the column is
missing, is not an `ENUM`, or has a nonempty `EXTRA` value, it prints a message rather than changing
the column; have a database administrator review that schema. It does **not** change check constraints.

```sql
SET @key_type = NULL, @key_nullable = NULL, @key_default = NULL, @key_charset = NULL,
    @key_collation = NULL, @key_comment = NULL, @key_extra = NULL;
SELECT COLUMN_TYPE, IS_NULLABLE, COLUMN_DEFAULT, CHARACTER_SET_NAME, COLLATION_NAME, COLUMN_COMMENT, EXTRA
INTO @key_type, @key_nullable, @key_default, @key_charset, @key_collation, @key_comment, @key_extra
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'tournament_extra_properties' AND COLUMN_NAME = 'property_key';

SET @key_sql = CASE
  WHEN @key_type IS NULL OR LOWER(LEFT(@key_type, 5)) <> 'enum(' OR COALESCE(@key_extra, '') <> ''
    THEN 'SELECT ''No compatible ENUM column found; inspect the schema before proceeding'' AS result'
  WHEN LOCATE(QUOTE('ALLOW_PARTICIPANT_TEAM_SELECTION'), @key_type) > 0
    THEN 'SELECT ''Team-selection enum value already present'' AS result'
  ELSE CONCAT(
    'ALTER TABLE tournament_extra_properties MODIFY COLUMN property_key ',
    LEFT(@key_type, CHAR_LENGTH(@key_type) - 1), ',', QUOTE('ALLOW_PARTICIPANT_TEAM_SELECTION'), ')',
    ' CHARACTER SET `', @key_charset, '` COLLATE `', @key_collation, '`',
    IF(@key_nullable = 'NO', ' NOT NULL', ' NULL'),
    IF(@key_default IS NULL, '', CONCAT(' DEFAULT ', QUOTE(@key_default))),
    IF(COALESCE(@key_comment, '') = '', '', CONCAT(' COMMENT ', QUOTE(@key_comment)))
  )
END;
PREPARE key_migration FROM @key_sql;
EXECUTE key_migration;
DEALLOCATE PREPARE key_migration;
```

Re-run the inspection query and confirm that the enum includes the new value. If any existing check
constraint restricts `property_key`, it must also permit the new value; preserve its other permitted
values and enforcement state. **Do not drop an unknown or custom constraint blindly.** If the column
is a `VARCHAR`, do not convert it to an enum; inspect any check constraints instead.

For PostgreSQL, inspect the column type and checks before the upgrade:

```sql
SELECT data_type, udt_schema, udt_name
FROM information_schema.columns
WHERE table_schema = current_schema() AND table_name = 'tournament_extra_properties' AND column_name = 'property_key';
SELECT conname, pg_get_constraintdef(oid)
FROM pg_constraint
WHERE conrelid = 'tournament_extra_properties'::regclass AND contype = 'c';
```

If a check constraint limits `property_key`, update it to accept
`ALLOW_PARTICIPANT_TEAM_SELECTION` while retaining all existing allowed values. In particular,
the older tenancy migration may have created `tournament_extra_properties_property_key_check`.
If the column uses a native PostgreSQL enum, its type must also contain the new value; enum type
changes have transaction and version-specific restrictions. Ask a database administrator to adapt
the migration to that schema rather than replacing a custom constraint or type with a fixed list.
Verify the resulting type and constraints before restarting.

The self-registration script adds `registration_version` to tournaments, `team_preference` and `pending_review` to
roles, and the tenant-scoped role uniqueness constraint. It removes historical duplicate role rows before adding the
constraint. The registration-review script adds the request history and reservation table.

The participant hash script adds `participants.id_card_hash` and its lookup index. Existing encrypted identity values
are backfilled lazily on the write path; until then, lookups fall back to scanning only rows without a hash. The unique
index script must run after the hash script. Back up the database and resolve any duplicate non-null identity hashes
before creating the unique index; the migration fails rather than deleting or combining participants.

The guest invitation script adds an independent revocation version. **Existing guest QR codes must be regenerated**
after the upgrade: older tickets have no expiry or version and are rejected. New guest links expire after 30 days.
An editor or administrator can revoke them with `POST /qr/guest/tournament/{tournamentId}/renew`; guest JWTs already
issued remain valid until their own expiry.

MySQL DDL commits implicitly, so restore the verified backup instead of rerunning a partially applied script. The
self-registration and participant unique scripts are guarded and safe to rerun after a partial failure; the participant
hash script is not.

The authenticated `v2:` database encryption format introduced in 3.8.0 does not require a bulk data migration. Existing
legacy values remain readable and are upgraded on their next write. Preserve the existing `database.encryption.key`
during the upgrade.

### Browser authentication cookies

3.8.0 moves the browser session out of `localStorage` and into a host-only,
`HttpOnly`, `Secure`, `SameSite=Lax` cookie with double-submit CSRF protection.
No database migration is required. Serve the frontend and the API from the same
HTTPS site (a shared reverse proxy is the simplest option), keep the frontend
origin in `SERVER_CORS_DOMAINS`, and make sure browsers can reach the backend over
HTTPS. Cross-site third-party-cookie restrictions may block host-only cookies;
use a shared origin instead of relaxing the cookie. Bearer API clients and
scripts keep working unchanged. See the
[security migration document](https://github.com/softwaremagico/KendoTournamentManager/blob/main/documents/security/browser-authentication-migration.md)
for the cookie contract and rollback notes.

After upgrading, see [Tournament self-registration](./Tournament-Self-Registration) to generate invitations and renew
old links.

# From 3.6.0 to 3.7.0

Version 3.7.0 updates the Docker database images to **PostgreSQL 19.0** (default) and **MySQL 9.7.4 LTS**. The
application schema is still applied automatically by Hibernate `ddl-auto=update`; upgrading the database engine
itself is a separate manual step described below.

## Index update script

Check which indexes already exist before applying these statements. Run PostgreSQL `CREATE INDEX CONCURRENTLY`
outside a transaction block; the MySQL statements are not guarded against an existing index name and DDL commits
implicitly. Test the commands on a restored copy and monitor the database during index creation.

```sql
-- PostgreSQL
CREATE INDEX CONCURRENTLY IF NOT EXISTS ind_duels_by_fight_duel ON duels_by_fight (duel_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS ind_roles_tenant_tournament_type ON roles (tenant_id, tournament, role_type);
CREATE INDEX CONCURRENTLY IF NOT EXISTS ind_tournament_groups_tenant_level_index
    ON tournament_groups (tenant_id, tournament, group_level, group_index);
CREATE INDEX CONCURRENTLY IF NOT EXISTS ind_fights_tenant_tournament_shiaijo ON fights (tenant_id, tournament, shiaijo);
CREATE INDEX CONCURRENTLY IF NOT EXISTS ind_fights_tenant_tournament_level ON fights (tenant_id, tournament, fight_level);
CREATE INDEX CONCURRENTLY IF NOT EXISTS ind_achievements_tenant_tournament_type_grade_created
    ON achievements (tenant_id, tournament, achievement_type, achievement_grade, created_at);
```

```sql
-- MySQL
ALTER TABLE duels_by_fight ADD INDEX ind_duels_by_fight_duel (duel_id), ALGORITHM=INPLACE, LOCK=NONE;
ALTER TABLE roles ADD INDEX ind_roles_tenant_tournament_type (tenant_id, tournament, role_type), ALGORITHM=INPLACE, LOCK=NONE;
ALTER TABLE tournament_groups ADD INDEX ind_tournament_groups_tenant_level_index
    (tenant_id, tournament, group_level, group_index), ALGORITHM=INPLACE, LOCK=NONE;
ALTER TABLE fights ADD INDEX ind_fights_tenant_tournament_shiaijo (tenant_id, tournament, shiaijo), ALGORITHM=INPLACE, LOCK=NONE;
ALTER TABLE fights ADD INDEX ind_fights_tenant_tournament_level (tenant_id, tournament, fight_level), ALGORITHM=INPLACE, LOCK=NONE;
ALTER TABLE achievements ADD INDEX ind_achievements_tenant_tournament_type_grade_created
    (tenant_id, tournament, achievement_type, achievement_grade, created_at), ALGORITHM=INPLACE, LOCK=NONE;
```

## Database engine major-version upgrade

> **Warning:** Changing the image tag alone does **not** migrate an existing database or convert its data files.
> Hibernate only updates the application schema. PostgreSQL changes its on-disk format between major versions, and MySQL
> cannot jump from 8.0 directly to 9.7 LTS. Use a logical dump/restore into a fresh volume and keep the old volume until
> the upgraded application has been verified.

### Before you start

- Take a verified backup of the database **and** of the Docker volume.
- Stop the backend (and the frontend/reverse proxy) so no writes happen during the copy.
- Make sure there is enough free disk space for the dump plus a copy of the volume.
- Note the values of `database_name`, `database_user` and `database_password` from `.env`.
- Read the rollback steps below. Do not delete the old volume or the backups until everything works.

### Automated migration (Docker deployments)

The repository includes [`docker/scripts/migrate-database.sh`](https://github.com/softwaremagico/KendoTournamentManager/blob/main/docker/scripts/migrate-database.sh).
Update the Compose files to the new image tags first, then run:

```bash
cd KendoTournamentManager
./docker/scripts/migrate-database.sh \
  --compose-file docker/docker-compose.yml \
  --env-file docker/.env
```

The script stops the application, dumps the old database, saves a `*.volume.tar.gz` physical backup, recreates the volume
with the new image, restores the dump, checks the table count and leaves the application stopped. Backups are written to
`.db-backups/` by default.

Useful options: `--backup-dir DIR`, `--source-image IMAGE` (for example `postgres:16` or `mysql:8.0.46`),
`--source-volume NAME` and `--yes` to skip the confirmation prompt.

Review the migration plan and confirm only after checking the source image and volume. If the old container is absent
or its image cannot be detected correctly, specify its actual image with `--source-image IMAGE`. Start the application
after the migration and verify its data before removing any backups:

```bash
docker compose --env-file docker/.env -f docker/docker-compose.yml up -d
```

### More than one database volume

If the script reports `Expected exactly one kendo-tournament-database volume`, list the candidates:

```bash
docker volume ls --filter "name=kendo-tournament-database"
```

If the old database container still exists, inspect its mounts (this also works for a stopped container):

```bash
docker inspect kendo-tournament-database \
  --format '{{range .Mounts}}{{println .Type .Name "->" .Destination}}{{end}}'
```

Identify the volume mounted at `/var/lib/postgresql/data` for the old PostgreSQL container or `/var/lib/mysql` for
MySQL. If the container no longer exists, inspect the candidate volumes with `docker volume inspect NAME` and check
the deployment configuration and backups. Do not guess. Confirm that the selected volume is also the one used by
the target Compose deployment: the script deletes it, while Compose starts the volume configured for that deployment.

Pass the exact Docker volume name to the script:

```bash
./docker/scripts/migrate-database.sh \
  --compose-file docker/docker-compose.yml \
  --env-file docker/.env \
  --source-volume ACTUAL_VOLUME_NAME
```

Do not delete other volumes merely to make autodetection succeed.

### Missing `TRAEFIK_BASIC_AUTH_USERS`

If Docker Compose reports that `TRAEFIK_BASIC_AUTH_USERS` is missing, configure a unique Basic Auth credential in
`docker/.env` for the Traefik dashboard and Swagger UI. Generate a bcrypt hash, entering the password when prompted:

```bash
htpasswd -nB -C 12 admin
```

Copy the entire output into `docker/.env`, using single quotes to preserve the `$` characters:

```dotenv
TRAEFIK_BASIC_AUTH_USERS='admin:$2y$12$REPLACE_WITH_GENERATED_HASH'
```

Use the actual generated output, not the example. Run Compose with `--env-file docker/.env`. The migration script may
use a temporary placeholder to parse the Compose file when this value is empty; that placeholder is not a real
credential and does not configure the application for normal startup.

If Compose warns that a seemingly random variable is not set, it may be interpreting a `$` in an unquoted hash
or secret as a variable reference. Check the affected entry in `.env` and use single quotes around its complete value.
Do not share secrets or hashes when asking for help.

### Missing `database_encryption_key`

Set `database_encryption_key` in `docker/.env`. It protects sensitive database fields, so **retain the existing
value** when upgrading: a new key cannot decrypt data encrypted with the old one. Recover a missing key from the
previous deployment configuration or a secure backup. Do not generate a replacement for existing encrypted data.

If the existing installation used an empty key, keep `database_encryption_key=` empty. This disables field-level
encryption and is not recommended in production. Older Compose files may reject an empty value; update the Compose
file to a version that permits it. For a fresh installation, generate a key with `openssl rand -hex 32` and keep a
secure backup. Similarly, preserve the existing database credentials and JWT secret; an empty required `jwt_secret`
must also be configured.

### PostgreSQL access through an SSH tunnel

For DataGrip or another client connecting through an SSH tunnel, the PostgreSQL container needs a port published on
the Docker host. The updated Compose configuration attaches the database to both `containers` and `external` and
publishes `127.0.0.1:5432:5432`, so the port is available locally on the host rather than directly on the network.
The additional Docker network reduces isolation: other containers attached to that network may reach PostgreSQL.

After applying the Compose configuration, recreate the database container (do not use `down -v`):

```bash
docker compose --env-file docker/.env -f docker/docker-compose.yml up -d --force-recreate kendo-tournament-database
docker port kendo-tournament-database
```

The output should include `5432/tcp -> 127.0.0.1:5432`. In DataGrip, keep the SSH connection and use `127.0.0.1`
as the database host and `5432` as its port; this host is resolved at the remote end of the tunnel. If the host
port is already in use, change the mapping to `127.0.0.1:5433:5432` and use database port `5433` in DataGrip.
Run `SELECT version();` in the client to verify that it connects to the upgraded PostgreSQL server.


### Manual migration: PostgreSQL 14 → 19

1. Stop the application writers but **keep the old database container running** for the dump.
2. Dump every database, role and tablespace with the tools of the new version (replace the placeholders with your
network and credentials). `pg_dumpall` needs suitable database privileges; verify the dump includes the databases
and roles required by the installation. Do not put real passwords in shared shell history or published logs:

```bash
docker run --rm --network <compose-network> -e PGPASSWORD=<database-password> postgres:19.0 \
  pg_dumpall -h kendo-tournament-database -U <database-user> > db-backup.sql
```

3. Verify the logical dump, stop the old database container, then back up the old volume physically:

```bash
docker run --rm -v <old-volume>:/volume:ro -v "$PWD":/backup alpine:3.22 \
  tar czf /backup/postgres-volume.tar.gz -C /volume .
```

4. Verify the physical backup. Configure the target Compose deployment to use
a **different, new volume**, and start `postgres:19.0` against that volume. Keep the old volume untouched for rollback.
**PostgreSQL 18+ changed the data directory**: mount the new volume at `/var/lib/postgresql` (not
`/var/lib/postgresql/data`). Check the target Compose configuration before starting it.

5. Restore the dump and refresh the planner statistics:

```bash
docker exec -i -e PGPASSWORD=<database-password> kendo-tournament-database \
  psql -U <database-user> -d postgres -f - < db-backup.sql
docker exec -e PGPASSWORD=<database-password> kendo-tournament-database \
  vacuumdb -U <database-user> -d <database-name> --analyze
```

   The image may already have created a role or database also present in the dump. Inspect every restore error
   and confirm the intended objects, owners and data were restored; do not assume errors are harmless. `psql`
   continues after errors unless configured otherwise.

6. Compare the number of tables in `<database-name>` with the old database before starting the backend.

### Manual migration: MySQL 8.4 → 9.7 LTS (and 8.0 → 9.7)

1. Stop the application, then dump the application database:

```bash
docker exec -e MYSQL_PWD=<database-password> kendo-tournament-database \
  mysqldump -u <database-user> --databases <database-name> --single-transaction \
  --set-gtid-purged=OFF --no-tablespaces > db-backup.sql
```

2. If the source is **MySQL 8.0**, restore this dump into a temporary `mysql:8.4.13` instance first, dump it again, and
   use that second dump for the final restore. MySQL 8.0 → 9.7 LTS is not a supported upgrade path.

3. Back up the old volume and verify the backup, then stop the old database. Configure and start `mysql:9.7.4`
   with a different fresh volume mounted at `/var/lib/mysql`. Keep the old volume for rollback.

4. Restore the dump and verify:

```bash
docker exec -i -e MYSQL_PWD=<database-password> kendo-tournament-database \
  mysql -u root < db-backup.sql
docker exec -e MYSQL_PWD=<database-password> kendo-tournament-database \
  mysql -u root -N -B -e "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='<database-name>';"
```

> **Note:** `mysql_native_password` was removed in MySQL 9.x. Make sure application accounts use
> `caching_sha2_password` before upgrading.

### Rollback

If the upgrade fails, keep the backups and:

1. Restore the previous Compose file.
2. Remove the recreated volume, create it again, and extract the `*.volume.tar.gz` backup into it:

```bash
docker volume rm <volume>
docker volume create <volume>
docker run --rm -v <volume>:/volume -v "$PWD":/backup alpine:3.22 \
  tar xzf /backup/postgres-volume.tar.gz -C /volume
```

3. Start the stack with the old image tag and verify the application before deleting any backup.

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
curl -fLO https://raw.githubusercontent.com/softwaremagico/KendoTournamentManager/<release-tag>/documents/migrations/3.6.0-tenancy-mysql.sql
```

Replace `<release-tag>` with the exact deployed release's tag and verify the downloaded script before running it.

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

For PostgreSQL 14 or newer, use `documents/migrations/3.6.0-tenancy-postgresql.sql` from the exact 3.6.0
release being deployed, not an unverified later revision.

# From version 3.4.0 to 3.5.0

> **Warning:** The SQL below is historical PostgreSQL DDL for this specific upgrade. Back up the database, stop
> application writes and test on a restored copy first. Inspect existing constraints and preserve any additional
> values required by your actual schema; fixed lists from an older release can reject newer data. MySQL may use
> different column types or constraint syntax and requires a separately reviewed migration.

Add the constraints needed for the new Swiss tournament type and its properties:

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

Version 3.5.0 also adds the `SWISS_WINNER` and `BUCHHOLZ_WHISPERER` achievement types. Hibernate `ddl-auto=update`
creates new columns but does **not** refresh existing `CHECK` constraints, so databases upgraded from 3.4.x may still
have an `achievements_achievement_type_check` constraint that rejects the new values when achievements are generated
(`DataIntegrityViolationException: ... violates check constraint "achievements_achievement_type_check"`). Update the
constraint to include the full current enum list.

**PostgreSQL:**

```sql
ALTER TABLE achievements DROP CONSTRAINT IF EXISTS achievements_achievement_type_check;

ALTER TABLE achievements
    ADD CONSTRAINT achievements_achievement_type_check
        CHECK ((achievement_type)::text = ANY
               (ARRAY [('BILLY_THE_KID'::character varying)::text, ('LETHAL_WEAPON'::character varying)::text, ('TERMINATOR'::character varying)::text, ('JUGGERNAUT'::character varying)::text, ('THE_KING'::character varying)::text, ('LOOKS_GOOD_FROM_FAR_AWAY_BUT'::character varying)::text, ('I_LOVE_THE_FLAGS'::character varying)::text, ('THE_TOWER'::character varying)::text, ('THE_CASTLE'::character varying)::text, ('ENTRENCHED'::character varying)::text, ('A_LITTLE_OF_EVERYTHING'::character varying)::text, ('BONE_BREAKER'::character varying)::text, ('FLEXIBLE_AS_BAMBOO'::character varying)::text, ('SWEATY_TENUGUI'::character varying)::text, ('THE_WINNER'::character varying)::text, ('THE_WINNER_TEAM'::character varying)::text, ('SWISS_WINNER'::character varying)::text, ('BUCHHOLZ_WHISPERER'::character varying)::text, ('WOODCUTTER'::character varying)::text, ('HEAD_SHOT'::character varying)::text, ('YOU_ARE_UNDER_ARREST'::character varying)::text, ('THE_NEVER_ENDING_STORY'::character varying)::text, ('LOVE_SHARING'::character varying)::text, ('MASTER_THE_LOOP'::character varying)::text, ('TIS_BUT_A_SCRATCH'::character varying)::text, ('FIRST_BLOOD'::character varying)::text, ('DARUMA'::character varying)::text, ('STORMTROOPER_SYNDROME'::character varying)::text, ('V_FOR_VENDETTA'::character varying)::text, ('SITH_APPRENTICES_ALWAYS_KILL_THEIR_MASTER'::character varying)::text, ('DETHRONE_THE_KING'::character varying)::text, ('CLIMB_THE_LADDER'::character varying)::text, ('LONG_PATH'::character varying)::text]));
```

**MySQL 8.0.16+** (check constraints are enforced; the constraint name may differ, inspect with
`SELECT CONSTRAINT_NAME FROM information_schema.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'achievements' AND CONSTRAINT_TYPE = 'CHECK';`):

```sql
ALTER TABLE achievements DROP CHECK achievements_achievement_type_check;

ALTER TABLE achievements
    ADD CONSTRAINT achievements_achievement_type_check
        CHECK (achievement_type IN ('BILLY_THE_KID','LETHAL_WEAPON','TERMINATOR','JUGGERNAUT','THE_KING','LOOKS_GOOD_FROM_FAR_AWAY_BUT','I_LOVE_THE_FLAGS','THE_TOWER','THE_CASTLE','ENTRENCHED','A_LITTLE_OF_EVERYTHING','BONE_BREAKER','FLEXIBLE_AS_BAMBOO','SWEATY_TENUGUI','THE_WINNER','THE_WINNER_TEAM','SWISS_WINNER','BUCHHOLZ_WHISPERER','WOODCUTTER','HEAD_SHOT','YOU_ARE_UNDER_ARREST','THE_NEVER_ENDING_STORY','LOVE_SHARING','MASTER_THE_LOOP','TIS_BUT_A_SCRATCH','FIRST_BLOOD','DARUMA','STORMTROOPER_SYNDROME','V_FOR_VENDETTA','SITH_APPRENTICES_ALWAYS_KILL_THEIR_MASTER','DETHRONE_THE_KING','CLIMB_THE_LADDER','LONG_PATH'));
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

# From 2.14.1 to 2.14.2

Guidance for upgrading from version 2.14.1 to 2.14.2:

This is historical guidance for the specific 2.14.1 → 2.14.2 upgrade, not a general recovery procedure.
Back up and verify the database, test against a restored copy and follow each subsequent applicable migration
before deploying a newer release.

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

The historical 2.14.2 migration required recreating user records. **Do not delete user or role tables as a routine
upgrade or password-recovery step.** Deleting them removes access and can destroy account associations. For an
old installation that genuinely requires this historical migration, first test the release-specific procedure on a
restored backup and plan how to preserve or recreate the accounts. Current releases require explicitly configured
bootstrap credentials to provision a platform administrator; see [First Access](./First-access).
