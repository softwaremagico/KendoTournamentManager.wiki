# Database indexes

Kendo Tournament Manager declares the indexes needed by its entity mappings in
JPA and repeats them in the manual migration scripts under
[`documents/migrations`](https://github.com/softwaremagico/KendoTournamentManager/tree/main/documents/migrations).
The indexes described here were added for the most frequent queries after
tenancy was introduced.

All of them are **non-unique** performance indexes. They do not replace or
modify the existing `*_tenant_idx` indexes or the tenant-local unique
constraints (`clubs`, `tournaments`, `participants`, `authenticated_users`,
`teams`, `tournament_extra_properties`).

## Added indexes

| Table | Columns | Index name | Why it exists |
|-------|---------|------------|---------------|
| `duels_by_fight` | `duel_id` | `ind_duels_by_fight_duel` | Resolves a fight from an updated duel (`FightRepository.findByDuels`, called when scores are saved). |
| `roles` | `tenant_id`, `tournament`, `role_type` | `ind_roles_tenant_tournament_type` | Tenant-scoped role lookups by tournament and role type, including diploma/accreditation filters. |
| `tournament_groups` | `tenant_id`, `tournament`, `group_level`, `group_index` | `ind_tournament_groups_tenant_level_index` | Loads and updates groups ordered by level/index during generation and draw resolution. |
| `fights` | `tenant_id`, `tournament`, `shiaijo` | `ind_fights_tenant_tournament_shiaijo` | Refreshes all fights on a shiaijo after a duel is updated. |
| `fights` | `tenant_id`, `tournament`, `fight_level` | `ind_fights_tenant_tournament_level` | Loads a tournament round and finds the last generated level. |
| `achievements` | `tenant_id`, `tournament`, `achievement_type`, `achievement_grade`, `created_at` | `ind_achievements_tenant_tournament_type_grade_created` | Calculates hidden goals and recent achievements for a tournament. |

Column order follows the tenant filter first, then the most restrictive
equality predicates, then the range/ordering column where present.

## Applying them to an existing installation

New installations and normal upgrades that let Hibernate update the schema get
these indexes from the entity annotations. For an installation upgraded from
3.5.x with the manual tenancy scripts, run the platform script from
[Updating versions](./Updating-Versions#from-35x-to-360); it now creates both
the tenant-local uniqueness constraints and the indexes listed above.

PostgreSQL creates the new indexes with `CREATE INDEX CONCURRENTLY` after the
main migration transaction, so reads and writes are not blocked. MySQL uses
`ALTER TABLE ... ADD INDEX ... ALGORITHM=INPLACE, LOCK=NONE` (`CREATE INDEX`
does not accept those clauses in MySQL 8+). Both are online operations; the
PostgreSQL statement is safe to rerun (`IF NOT EXISTS`), while the MySQL script
remains single-use, as documented in the upgrade guide.

## Verification

The persistence tests check that the index names are unique across tables,
that the entity mappings declare these columns and that both migration scripts
contain the new index names. The end-to-end suite starts the application
against MySQL with `ddl-auto=create-drop`, so Hibernate creates the indexes and
exercises the corresponding queries during tournament generation, score
updates, shiaijo completion and achievement checks.
