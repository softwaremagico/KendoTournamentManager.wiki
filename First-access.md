# Logging in for the first time

Before the first login on a new installation, provision a platform administrator with explicit bootstrap credentials.
An anonymous login cannot create the first `SUPER_ADMIN`.

For Docker Compose, set `BOOTSTRAP_SUPER_ADMIN_USERNAME` and `BOOTSTRAP_SUPER_ADMIN_PASSWORD` in the deployment
environment or `.env` before starting the backend. For a standalone backend, configure
`bootstrap.super-admin.username` and `bootstrap.super-admin.password` instead. Use a unique username and a strong,
unique password; do not use the example credentials shown in the animation below.

On startup, the bootstrap process creates a platform administrator in the `Default` organization when both credentials
are configured and no `SUPER_ADMIN` exists. Once provisioning has succeeded, remove the bootstrap credentials and
recreate or restart the backend. See the [security migration guide](https://github.com/softwaremagico/KendoTournamentManager/blob/main/documents/UPDATING.md)
and your [installation instructions](./Installation) for details.

Open the application and sign in with the credentials you configured:

<img align="middle" src="./images/CreatingAdminUser.gif" width="1200" alt="Signing in with a provisioned administrator account">

> 🎬 **GIF walkthrough:** Enter the administrator username and password, then click **Take me in** to open the tournament list. The credentials in the GIF belong only to an isolated demonstration environment.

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
