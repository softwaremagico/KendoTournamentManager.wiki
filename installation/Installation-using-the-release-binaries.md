Download the release you want to use
from [this git project](https://github.com/softwaremagico/KendoTournamentManager/releases).
You will find two different files, one for the frontend and one for the backend.
You need to deploy the frontend and the backend in two different server applications.

For the frontend, unpack `kendo-tournament-frontend.zip` on a web server configured to replace
`__CSP_NONCE__` in `index.html` with a fresh unpredictable nonce for every response and not cache that HTML.
Without this substitution the content security policy blocks component styles.
See the [frontend security instructions](https://github.com/softwaremagico/KendoTournamentManager/blob/main/frontend/README.md#browser-content-security)
and the supplied nginx configurations.

The backend is released as a standalone JAR file.
Java JRE 25 or superior is needed to run this application.
And can be executed manually by typing the next command:

```
java -jar kendo-tournament-backend.jar 
```

Note that probably you need to configure the application.
For this purpose, you can use any ZIP tool to open the jar file, and edit the
file `BOOT-INF/classes/application.properties` as described on
this [Readme](https://github.com/softwaremagico/KendoTournamentManager/blob/main/backend/README.md).
Any change must be put inside the JAR file again to be used by the application.

## Configuration

Some properties of the project are customizable and, in some cases, must be customized for security reasons.
On the backend side you can see all configuration settings inside the
file [application.properties](https://github.com/softwaremagico/KendoTournamentManager/blob/main/backend/kendo-tournament-rest/src/main/resources/application.properties)

### Security

On the security level, you must perform the next actions to ensure that your running instance is safe:

#### Update the database encryption key

The property `database.encryption.key` protects supported sensitive database fields; it is not full-database
encryption. Keep it secret and retain the same key across restarts and upgrades. If it is left empty, field
encryption is disabled. Configure a long, random key through the deployment environment, for example:

```
DATABASE_ENCRYPTION_KEY=<long-random-secret>
```

Generate the secret using a trusted local tool such as `openssl rand -hex 32`, then store it securely.
Do not change or remove an existing key without a tested data migration and verified backup: doing so does not
re-encrypt existing records.

#### JWT secret key

`jwt.secret` signs authentication tokens and invitations; it does not encrypt network traffic. Use HTTPS for
transport and supply a long, unique random secret through `JWT_SECRET`. Keep it stable and secret. If left empty,
the backend generates a new secret on startup: existing sessions and signed invitations become invalid on restart.

```
JWT_SECRET=<different-long-random-secret>
```

### Database configuration

The project is based on Hibernate for handling the connections to the database, that means that you can switch
between different database providers.
Currently, for development purposes, it is configured to use MySQL 9.7 LTS,
and the configuration can be found on the
file [application.properties](https://github.com/softwaremagico/KendoTournamentManager/blob/main/backend/kendo-tournament-rest/src/main/resources/application.properties):

```
spring.kendo.datasource.driver-class-name=com.mysql.cj.jdbc.Driver
spring.kendo.datasource.platform=mysql
spring.kendo.datasource.jdbc-url=jdbc:mysql://localhost:3306/kendotournament?useSSL=false&autoReconnect=true
spring.kendo.datasource.username=user
spring.kendo.datasource.password=asd123
```

The Hibernate dialect is resolved automatically from `spring.kendo.datasource.platform`. Only set
`spring.kendo.datasource.hibernate.dialect` explicitly when using a custom dialect.

Update the configuration according to your needs. If you want to use a different database provider, remember to include
the corresponding `jar` dependency into the project or copy the `jar` into your server manually. If you have no
experience on this, focus only on changing the user and password. And remember to generate the
database `kendotournament` on your database where your user has the right access to it. 
