The project is divided in two parts frontend and backend. Each one must been compiled and run separately.

# Frontend

Frontend is based on Angular (that needs Node). You need to install Node 14 at least to execute this tool. 


## Configure

On the [environment folder](https://github.com/softwaremagico/KendoTournamentManager/tree/main/frontend/src/environments) there are multiple files to store the configuration variables for the server. As it is serving multiples environments, edit the ones you need (probably `environment.prod.ts`).

Set the backend server url if needed. You only must update it if the frontend and the backend are running on different hosts.

```
backendUrl: "http://localhost:8080/kendo-tournament-backend"
```

## Development server

Run `ng serve` for a dev server. Open a browser and navigate to `http://localhost:4200/`. You must be able to see the login screen of the application, but any login attempt will fail as the backend server is still offline. 


## Build

Run `ng build` to build the project (or `ng build --configuration=production`). The build artifacts will be stored in
the `dist/` directory. This folder is the one you need to deploy on a standard web server (apache, nginx, ...). Nothing special is required as the `dist` folder only includes `html` and `javascript` files that will been run in your browser. 



# Backend

The backend project is based on Java and Maven. You need to have both tools installed on your system.

## Compiling the project

As is based on Maven, simply run `mvn clean install` inside the `backend` folder.

## Configuration

Some properties of the project are customizable and, in some case must be customized for security reasons. On the backend
side you can see all configuration settings inside the file [application.properties](https://github.com/softwaremagico/KendoTournamentManager/blob/main/backend/kendo-tournament-rest/src/main/resources/application.properties)

### Security

On the security level, you must perform the next actions to ensure that your running instance is safe:

#### Update the database encryption key

The property `database.encryption.key` is used for database encryption purpose. Obviously this value must be keep in
secret. If the property is left empty, no encryption is applied on the database. Some examples of use are:

```
database.encryption.key=mypassword
```

#### JWT secret key

This setting configures the encryption token used for the communication between the frontend and the backend. Any value
is fine here meanwhile it is kept secret. If `jwt_secret` is left empty, the system will generate a random one on start.
Random is more secure, but any user will be forced to log in into the system again if the server is restarted.

```
jwt.secret=anotherpassword
```

### Database configuration

The project is based on Hibernate for handling the connections to the database, that means that you can easily switch
between different databases providers. Currently, for development purposes, is configured to use MySQL database (v5.7),
and the configuration can be found on the file [application.properties](kendo-tournament-rest/src/main/resources/application.properties) file:

```
spring.kendo.datasource.driver-class-name=com.mysql.jdbc.Driver
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQL5Dialect
spring.kendo.datasource.platform=mysql
spring.kendo.datasource.jdbc-url=jdbc:mysql://localhost:3306/kendotournament?useSSL=false
spring.kendo.datasource.username=user
spring.kendo.datasource.password=asd123
```

Update the configuration according to your needs. If you want to use a different database provider, remember to include
the corresponding `jar` dependency into the project or copy the `jar` into your server manually. If you have no experience on this, focus only on changing the user and password. And remember to generate the database `kendotournament` on your database where your user has the right access to it. 


## Running the project

We use Spring Boot as a framework for developing the backend. For running the project, first access to the
folder `backend/kendo-tournament-rest/target` after compiling and execute `mvn spring-boot:run`.


### Check API Endpoints

This project is using OpenAPI Documentation. You can check all available endpoints
on `http://localhost:8080/kendo-tournament-backend/` or using your server domain instead of localhost if is on
production. If you can see the endpoints description here, probably the backend is working correctly.

Note that the endpoints need the Bearer Auth Token to be executed. You can obtain it using the login service
on `auth/public/login` path, and the admin user credentials described on the next point of this wiki.


#### Initial user

A user is automatically inserted into the database to allow an admin to login into the application for the first time.
This user will be used to connect from the frontend to the backend endpoints and retrieve the needed data needed by the
application. You can find the script that generates the admin user
[here](https://github.com/softwaremagico/KendoTournamentManager/blob/main/backend/kendo-tournament-rest/src/main/resources/database/default-authenticated-users.sql). It is strongly recommended changing the user credentials on this script before running the software for the first time. The password must be encrypted using BCrypt algorithm. You can use an online tool like [this](https://bcrypt-generator.com/) for this
purpose.

