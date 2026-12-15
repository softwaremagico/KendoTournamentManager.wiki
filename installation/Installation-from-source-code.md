The project is divided in two parts frontend and backend. Each one must be compiled and run separately.

# Frontend

The frontend is based on Angular and needs Node.js and npm. For the current Angular 22
dependencies, use a supported Node version: `^22.22.3`, `^24.15.0`, or `>=26.0.0`.
Check the frontend lockfile when building a different revision.


## Configure

On the [environment folder](https://github.com/softwaremagico/KendoTournamentManager/tree/main/frontend/src/environments) there are multiple files to store the configuration variables for the server. As it is serving multiples environments, edit the ones you need (probably `environment.prod.ts`).

Set the backend server url if needed. You only must update it if the frontend and the backend are running on different hosts.

```
backendUrl: "http://localhost:8080/kendo-tournament-backend"
```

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
 
