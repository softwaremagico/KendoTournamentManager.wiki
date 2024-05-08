A guide for updating from one version to the next one. Only if an action is needed will be shown here.

# From 2.14.1 to 2.14.2
Due to some changes into the database encryption, the database structure has changed some columns types. If you have a version prior to 2.14.2, remember to update the next columns:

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


An example of a script for migrating from `2.14.1` to `2.14.2` on a PostgreSQL database can been found [here](https://raw.githubusercontent.com/softwaremagico/KendoTournamentManager/main/docker/2.14.1_to_2.14.2.postgres).

### Users

The way that a user logins into the system has been changed and new data is required. Please, remove any user on the `authenticated_users` table (and therefore, remove any role on `authenticated_user_roles`). Generate them again using the frontend as described [here](https://github.com/softwaremagico/KendoTournamentManager/wiki/First-access).