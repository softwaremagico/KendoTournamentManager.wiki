# Logging in for the first time

When you first log in, if you run Docker with the `database_populate_default_data` property set to `always`,
a default admin user will be created.
This user's email will be `admin@test.com`, and the password will be `asd123`.
The admin user is the platform administrator (`SUPER_ADMIN`) of the `Default` organization. It has full administrative
privileges: it can create new users and tenants (from **Administration → Tenants**).
Remember to change these default credentials promptly for security reasons.

It's important to note that using the `database_populate_default_data` property with a value of `always` is not
compatible with setting up database encryption (`database.encryption.key`).
In this case, the script's data won't be encrypted using your key.

However, if you prefer to have an encrypted database, you can set `database_populate_default_data` to `never` and
configure the `database.encryption.key` with your desired value.
By doing this, no pre-made initial data will be included during installation.
Consequently, no default users or data will be generated automatically.
In such a scenario, when you attempt to log in for the first time, enter the username and password you want to use.
The application creates the first account as `SUPER_ADMIN` and creates the `Default` organization if no organization
exists yet.
For example:

<img align="middle" src="./images/CreatingAdminUser.gif" width="800" alt="Creating the first user"> 

Please ensure to be cautious of any typos during this step, as it is a one-time process.
Remember that you will only set the password once without any confirmation.

## User management

As an administrator, you can create additional users and assign them roles from the **Registry → Users** section.
This is useful if multiple people need to manage tournaments or if you want to create a restricted operator account that
can only observe scores.

When tenancy is enabled, a new user is created in the organization currently selected by the administrator. See
[Tenancy and organizations](./Tenancy) for switching organizations and organization administration.

### Users table icons

These actions depend on your permissions. Select users before using the actions other than Add.
See [table controls](./Controls#tables) for common table features.

| Icon | Action |
|---|---|
| <img src="./icons/plus.svg" width="24" alt="Add"> | Create a user in the current organization. |
| <img src="./icons/minus.svg" width="24" alt="Delete"> | Delete selected users after confirmation. |
| <img src="./icons/edit.svg" width="24" alt="Edit"> | Edit exactly one selected user. |
| <img src="./icons/badge.svg" width="24" alt="Roles"> | Assign [roles](#roles) to exactly one selected user. |

### Changing your password

Any logged-in user can change their own password by navigating to their profile (user icon in the top right corner)
and selecting **Change Password**. Passwords must contain at least one uppercase letter, one lowercase letter, one
digit, and be at least seven characters long.

### Roles

| Role | Description |
|------|-------------|
| `ADMIN` | Full access: manage users, clubs, participants, tournaments, scores, configuration, and locking |
| `SUPER_ADMIN` | All `ADMIN` permissions, plus create, update and delete organizations from **Administration -> Tenants** |
| `EDITOR` | Like ADMIN but cannot manage users, cannot edit locked tournaments, and cannot link QR codes to participants |
| `VIEWER` | Read-only access to tournaments and scores; can use the timer, download PDFs, and view statistics |

Guest users (QR code access) and participant users (QR code access) are handled separately and do not require
a user account. See [Extra features](./Extra-features) for details.
