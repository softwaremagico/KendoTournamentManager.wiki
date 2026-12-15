# Frequently Asked Questions

## Installation and setup

### After reinstalling the Docker containers I get this error when accessing the tool:

```
Error connecting to the backend service. gets all failed: can't access property "code", Ie.error is null
```

Check that the backend is healthy and reachable first. Sign out and sign in again to establish a fresh browser session.
Current versions use an `HttpOnly` session cookie rather than a JWT in local storage; see
the [browser authentication migration guide](https://github.com/softwaremagico/KendoTournamentManager/blob/main/documents/security/browser-authentication-migration.md)
for HTTPS, cookie and proxy requirements.

### What are the initial login credentials?

There are no universal administrator credentials to use for a new installation. Configure a username and strong
password for the platform administrator before starting the backend, then sign in with those credentials. See
[first access](./First-access) for the Docker Compose and standalone configuration settings.

### I forgot the admin password. How do I reset it?

Passwords are stored in BCrypt format in the `authenticated_users` table of the database.
If another administrator is available, ask them to reset the password through user management.
Do not submit a real password to an online hash generator. If direct database recovery is necessary, back up the
database first and generate a BCrypt hash locally using a trusted tool before updating the relevant user's password.

### Can I run the application without Docker?

Yes. You can run the backend as a standalone JAR (`java -jar kendo-tournament-backend.jar`) and serve the frontend
from a web server configured for the frontend's per-response CSP nonce. See the
[installation from release binaries](./installation/Installation-using-the-release-binaries) page for details.

### Which database engines are supported?

The default Docker setup uses **PostgreSQL 19**. **MySQL 9.7 LTS** is the standalone default and is also fully supported; its JDBC driver is bundled in
the Docker images. Other Hibernate-compatible engines (Oracle, H2, HSQLDB) can be used by adding the appropriate JDBC
driver JAR to the backend. See
[Database engine major-version upgrade](./Versions#database-engine-major-version-upgrade) before changing the
image tag of an existing deployment.

---

## Tournament management

### Can I have multiple tournaments running at the same time?

Yes. The system supports as many tournaments as you need. Each tournament is independent, and you can switch between
them freely from the tournament list view.

### Can I edit or correct a score after it has been submitted?

Yes, while the tournament is unlocked. Open the match view; if the duel is already finished, select it and reopen
it before correcting the score, then finish it again. If the result has already affected a championship bracket,
additional correction may be needed: follow [correcting championship groups](./Tournament-execution#correcting-groups-in-the-championship-tree).

### What happens when two teams are tied?

Depending on the tournament format and ranking, the system can offer a **daihyōsen** (golden point) tie-breaking
match after the scheduled matches are completed. Multiple rounds of tie-breaking matches are supported if
more than two teams are tied. Swiss tournaments first apply their configured
[tie-break criteria](./Tournament-Swiss#swiss-tie-break-resolution-order).

### Can I use the same participant in multiple tournaments?

Yes. Participants are registered once in the system and can be assigned to any number of tournaments with different
roles (competitor, referee, volunteer, etc.).

### How do I import a large number of clubs or participants?

Use the **CSV import** feature available in the Clubs and Participants list views (since version 2.19.0).
See [Adding clubs](./Adding-clubs#adding-clubs-via-csv) and
[Adding participants](./Adding-participants#adding-participants-via-csv) for the file format.

---

## Features

### Can spectators follow the scores without an account?

Yes, if the **guest user** feature is enabled (`enable.guest.user=true`). Generate a QR code for the tournament and
display it on a screen or print it. Spectators scan the QR code and get read-only access to the live scores for that
tournament. See [Extra features — Guest Access](./Extra-features#Guest-Access) for details.

### Can I use multiple screens/tablets for different shiaijos?

Yes. Connect multiple devices to the same application instance and use the **Shiaijo Selection** filter to assign each
device to a specific shiaijo. Scores are synchronised in real time via WebSockets.
See [Multiple Shiaijos](./Multiples-Shiaijos) for details.

### Can I display the scores on a projector?

Yes. Open the score view in a browser, filter for the desired shiaijo, and activate **Projector mode** (the dedicated
button hides all controls). Press F11 to enter full-screen mode and hide the browser navigation bar.
See [Referee Support](./Referee-Support) for details.

### How do I disable the achievements system?

The frontend has an `achievementsEnabled` display setting. For Docker images built from the supplied Dockerfile,
set `achievements_enabled=false` before building and redeploying the frontend. Check the behavior in the
specific release and deployment you use: the reviewed frontend falls back to its compiled setting when the
runtime `config.js` value is false, so changing only that runtime value may not hide the wall.
This setting controls the frontend display; it does **not** establish that backend achievement calculations are disabled.

### Is there an API I can use to integrate with other systems?

Yes. The backend exposes a fully documented REST API (OpenAPI 3). Access the interactive Swagger UI at:

```
https://<your-domain>/kendo-tournament-backend/swagger-ui/index.html
```

Most endpoints require authentication; login, health checks and some registration endpoints are public.
Scripts can use JWT Bearer authentication, while the browser uses cookies and CSRF protection.
See the [API reference](./REST-API-Reference#authentication).

---

## Troubleshooting

### The backend container keeps restarting

Check the logs with `docker-compose logs kendo-tournament-backend`. Common causes:

- Incorrect database credentials in `.env`.
- The database container was not yet ready when the backend started — usually resolves itself after a few retries.
- Insufficient memory on the host machine.

### My Let's Encrypt certificate is not being issued

- Ensure your domain's DNS A record points to the server's public IP address.
- Ensure that ports **80** and **443** are open and not blocked by a firewall.
- Check Traefik logs: `docker-compose logs kendo-tournament-rproxy`.
- Note that Let's Encrypt enforces rate limits — if you have hit them, wait before retrying.

### The frontend shows "502 Bad Gateway"

The backend service is likely not yet healthy. Wait a few seconds and refresh the page.
If the issue persists, check backend logs: `docker-compose logs kendo-tournament-backend`.
