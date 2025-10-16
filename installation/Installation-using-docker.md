# Customizing the application

On the file `docker/.env` you can customize easily some properties
described [on the configuration](https://github.com/softwaremagico/KendoTournamentManager/wiki/Installation-using-the-release-binaries#configuration).
Please take a look at the next sections to understand what can/must be changed:

## Domain

### Using a custom domain

By default, I am assuming that you are deploying this application as a docker container on a server in the cloud.
That means that probably you already have a domain that you must set on the application.
Please, update `machine_domain` variable on `docker/.env` to match your existing domain.

```
machine_domain=<your-domain>
[...]
#Frontend
protocol=https
websocket_protocol=https
``` 

Use a `https` protocol as the system will automatically generate a certificate for you.
For additional details, please visit [Let's Encrypt](https://letsencrypt.org) and
section [Using REVERSE PROXY and Generating SSL](https://github.com/softwaremagico/KendoTournamentManager/wiki/Installation-using-docker#using-reverse-proxy-and-generating-ssl-certificates-for-the-first-time).

The reverse proxy uses the SSL port, which is the default port for the HTTPS protocol. Therefore, you can access the tool through your domain using
`https://<your-domain>/`

### Using localhost

You can deploy the application in your desktop computer for testing it also with docker.
It is not recommended for a real environment but is an easy way to check the state of the art on this application and if
it fits to your needs or not.

> **Note:** When accessing the tool via the localhost configuration without a domain, your computer will be isolated,
> and certain features will be unavailable. Actions such as using QR codes to connect to scoreboards or operating
> multiple
> devices for each shiaijo will not work because they are unable to communicate with your server.

On `docker/.env` set:

```
machine_domain=localhost
[...]
#Frontend
protocol=http
websocket_protocol=http
``` 

Since the system will be installed on localhost, SSL certificates are not required.

In the `docker/docker-compose.yml` file, comment out the following lines by adding a `#` at the beginning:

```
kendo-tournament-rproxy:
# - "traefik.http.routers.dashboard.tls.certresolver=https"

kendo-tournament-frontend:
# - "traefik.http.routers.kendo-tournament-frontend.tls.certresolver=https"

kendo-tournament-backend:
# - "traefik.http.routers.kendo-tournament-backend.tls.certresolver=https"
# - "traefik.http.routers.kendo-tournament-backend-api.tls.certresolver=https"
```

Additionally, change `https` to `http` in these lines:

```
kendo-tournament-rproxy:
- "traefik.http.routers.dashboard.entrypoints=http"

kendo-tournament-frontend:
- "traefik.http.routers.kendo-tournament-frontend.entrypoints=http"

kendo-tournament-backend:
- "traefik.http.routers.kendo-tournament-backend.entrypoints=http"
- "traefik.http.routers.kendo-tournament-backend-api.entrypoints=http"
```

Next, remove all SSL configurations from the reverse proxy by commenting out this line in `/docker/traefik/Dockerfile`:

```
#ADD config/* /config/
```

This prevents copying SSL configurations to the server.
Then, disable all HTTP to HTTPS redirections in `/docker/traefik/traefik.yml` by commenting out the following lines:

```
entryPoints:
  http:
    address: ":80"
#    http:
#      redirections:
#        entryPoint:
#          to: https
#          scheme: https
#          permanent: true
#  https:
#    address: ":443"

```

Optionally, to prevent the tool from running continuously on your computer when not desired, modify the `docker/docker-compose.yml` file as follows:

```
kendo-tournament-rproxy:
  # restart: always
  restart: unless-stopped

kendo-tournament-frontend:
  # restart: always
  restart: unless-stopped

kendo-tournament-backend:
  # restart: always
  restart: unless-stopped
```

This configuration allows you to stop the tool at any time by executing `docker-compose stop` within its docker directory.

Finally, deploy the application using the usual `docker-compose` command.

> **Tip:** If you have attempted to access localhost with HTTPS enabled, it is possible that the redirect from HTTPS to
> HTTP has been cached in your browser.
> Ensure that the final URL in your browser is `http://localhost` and that it does not change to `https://localhost`
> automatically.
> If this is the case, temporarily disable your browser cache or clear it completely.
> You can also try using a different browser or switch to incognito mode.

Finally, verify that all services are running properly by executing the command:

```
docker ps
```

Alternatively, wait for at least 30 seconds to confirm that all services have started.

When accessing the tool via `localhost` without SSL and using the HTTP protocol, use the URL `http://localhost/`.

#### Troubleshooting

If you continue to experience issues when accessing `localhost`, please follow these steps:

1. Verify that you have completed all the instructions outlined above. Consider downloading a fresh copy of the tool to ensure all configuration files are
   correct.

2. Confirm that the backend is operational by checking the logs using the command `docker logs kendo-tournament-backend`. Look for a `### Server started ###`
   message within the log, typically appearing shortly after the tool’s title.

3. Try accessing the backend directly at `http://localhost/kendo-tournament-backend` to confirm if the API is reachable.

4. Make sure that any third-party software, such as antivirus programs or firewalls, is not interfering with the application. Adjust their settings accordingly
   if necessary.

## Using a different database engine.

If you want to use a different database engine, add the correct jar dependency with the jdbc connector
in `backend/libraries`. Configure these specific variables in the `.env` file:

```
database_type=postgresql  (hsqldb, h2, oracle, mysql, postgresql, ...)
database_name=database
database_password=mypass
database_user=myuser
database_port=5432
```

## Security passwords

Variable `jwt_secret` is used for encrypting JWT token related to the REST API authorization. Please change it and avoid
using the default one. If `jwt_secret` is left empty, the system will generate a random one on start. Random is more
secure, but any user will be forced to log in into the system again if the server is restarted.

Variable `database_encryption_key` will encrypt some personal data information stored on a database, to ensure a
higher level of privacy.
If you want to check the content of your database using any other external software, please leave this variable with a
blank value.
Otherwise, change the default value to any other that only you know.
Remember that if you set your database to be encrypted, the property `database_populate_default_data` must be set
to `never`, as the pre-made script has data that is
not encrypted and therefore incompatible with your encryption.

# Using REVERSE PROXY and SSL certificates

Currently, we are using Traefik that handles the SSL certificate generation.
No extra action is needed if you have your own domain.
Wait for a few minutes and ensure that your domain is redirected to this application and Traefik will handle it.

### Changing Traefik dashboard password

Remember that you can check the Traefik status accessing to its dashboard.
By default, is protected by user `admin` and password `0b186336d5`.
I recommend changing it as soon as possible.
For this purpose, you can use `htpasswd` tool on a
Unix system:

```
echo $(htpasswd -nB user) | sed -e s/\\$/\\$\\$/g
```

The `sed` command is due to the docker-compose needs to scape any `$` character to `$$`. Ensure that is the case in your
output.

Finally, update the `docker-compose.yml` file with the obtained password, replacing the next line with the content
obtained from the value obtained on the previous step:

```
  - "traefik.http.middlewares.auth.basicauth.users=admin:<<put here your new hashed password>>"
```

Regenerate the docker container with
a `docker-compose build --no-cache kendo-tournament-rproxy && docker-compose up -d kendo-tournament-rproxy` and the new
password will be used.

# Using docker official image from DockerHub

Since version `2.17.9`, a Docker image has been published on DockerHub, making it readily available for direct use on your system.

> **Note**: In this section, it is assumed that you already have access to a database server or can utilize any database container of your choice.

## Using the official backend image

It is necessary to specify certain configuration details required for the tool to function correctly.
For instance, create an `application.properties` file with the following content:

```
server.port=8080
server.schema=https
server.domain=<<machine-domain>>
spring.kendo.datasource.platform=mysql
spring.usermanager.datasource.hibernate.dialect=org.hibernate.dialect.MySQL8Dialect
spring.usermanager.datasource.driver-class-name=com.mysql.cj.jdbc.Driver
spring.kendo.datasource.jdbc-url=jdbc:mysql://<<container-server>>:3306/kendotournament?useSSL=false&autoReconnect=true
spring.kendo.datasource.username=<<database-user>>
spring.kendo.datasource.password=<<database-password>>
database.encryption.key=<<key>>
jwt.secret=<<a-secret>>
```

> **Note**: In this example, it is assumed that you are connecting to a MySQL server.
> If this is not the case, please refer to
>
section "[Using a different database engine](https://github.com/softwaremagico/KendoTournamentManager/wiki/Installation-using-docker#using-a-different-database-engine)"

Additionally, you may include optional properties such as:

```
enable.guest.user=false
enable.participant.access=false
```

Subsequently, create the container using the official Docker image:

```
docker run --name kendo-tournament-backend --rm softwaremagico/kendo-tournament-manager-backend \
-v ./application.properties:/opt/application.properties \
-e EXTERNAL_CONFIG_FILE='/opt/application.properties'
```

The environment variable `EXTERNAL_CONFIG_FILE` directs Spring to locate an alternative `application.properties` file;
therefore, it must correspond to the volume you have just created.

This configuration will ensure that your properties override the default settings.

## Using the official frontend image

On the frontend side, basic configuration is required to establish a connection with the backend server. Create a `config.js` file as follows:

```
__config = {
  backendUrl: '"https://<<machine-domain>>/kendo-tournament-backend',
  websocketsUrl: 'https://<<machine-domain>>/kendo-tournament-backend/websockets',
  achievementsEnabled: true,
  checkForNewVersion: false,
}
```

When creating the frontend container, mount this file as a volume in the following manner:

```
docker run --name kendo-tournament-frontend --rm softwaremagico/kendo-tournament-manager-frontend \
-v ./config.js:/www/config/config.js
```

## Using reverse proxy image

To utilize the reverse proxy necessary for operating this tool as a public web server, create a `traefik.yml` file with content similar to the example below:

```
api:
  dashboard: true
  debug: true

log:
  level: DEBUG



entryPoints:
  http:
    address: ":80"
    http:
      redirections:
        entryPoint:
          to: https
          scheme: https
          permanent: true
  https:
    address: ":443"


providers:
  file:
    directory: /config/
    watch: true
  docker:
    endpoint: "unix:///var/run/docker.sock"
    exposedByDefault: false


certificatesResolvers:
  https:
    acme:
      email: "<<YOUR EMAIL HERE>>"
      storage: /letsencrypt/acme.json
      httpChallenge:
        entryPoint: http


```

Please remember to replace the placeholder string `<<YOUR EMAIL HERE>>` with a valid email address, as it is required for obtaining the SSL certificate.

Finally, you may deploy the container including this file by mounting it as a volume that replaces the original configuration:

```
docker run --name kendo-tournament-rproxy --rm softwaremagico/kendo-tournament-manager-rproxy \
-v ./traefik.yml:/traefik.yml   
```

> **Note:** The previously provided examples assume that you possess a custom domain and that the server will be publicly accessible.
> If this is not the case, please refer to the section
> titled "[Using a custom domain.](https://github.com/softwaremagico/KendoTournamentManager/wiki/Installation-using-docker#using-a-custom-domain)"