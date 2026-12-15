The project is divided in two parts frontend and backend. Each one must be compiled and run separately.

# Frontend

The frontend is based on Angular and needs Node.js and npm. For the current Angular 22
dependencies, use a supported Node version: `^22.22.3`, `^24.15.0`, or `>=26.0.0`.
Check the frontend lockfile when building a different revision.


## Configure

The [environment files](https://github.com/softwaremagico/KendoTournamentManager/tree/main/frontend/src/environments)
provide compiled defaults. The runtime [`src/config/config.js`](https://github.com/softwaremagico/KendoTournamentManager/blob/main/frontend/src/config/config.js)
can override the backend and WebSocket URLs. Check both the selected build environment and the deployed runtime
configuration; an override takes precedence over the compiled URL.

For example, for a local backend the runtime configuration contains:

```js
backendUrl: 'http://localhost:8080/kendo-tournament-backend',
websocketsUrl: 'ws://localhost:8080/kendo-tournament-backend/websockets',
```

For a remote deployment use the externally reachable HTTPS and WebSocket URLs, and configure CORS and cookies
as described in the [browser authentication guide](https://github.com/softwaremagico/KendoTournamentManager/blob/main/documents/security/browser-authentication-migration.md).

## Development server

From the repository's `frontend` directory, install the locked dependencies and start the development server:

```bash
npm ci
npm start
```

Open `http://localhost:4200/`. Login requires a running, configured backend and database.


## Build

Run `npm run build` in `frontend`. This prepares the translation assets and builds the application in `dist/`.
For deployment, the server must replace the `__CSP_NONCE__` placeholder in `index.html` with a fresh unpredictable
nonce on every response and must not cache that HTML. A plain static server without nonce substitution blocks
component styles. See the [frontend security instructions](https://github.com/softwaremagico/KendoTournamentManager/blob/main/frontend/README.md#browser-content-security)
and the supplied nginx configurations.



# Backend

The backend project is based on Java and Maven. Install JDK 25 and Maven, and configure a supported database.


## Configuration

Configure the backend as described [here](./Installation-using-the-release-binaries#configuration), without unpacking a JAR.
Replace development secrets before exposing the application.


## Compiling the project

As is based on Maven, simply run `mvn clean install` inside the `backend` folder. This will generate the final `jar` on the `backend\kendo-tournament-rest/target`. Remember that you need to put the correct configuration settings before compiling it. 
 
