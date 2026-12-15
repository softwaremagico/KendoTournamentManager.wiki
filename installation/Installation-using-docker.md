# Customizing the application

On the file `docker/.env` you can customize easily some properties
described [on the configuration](./Installation-using-the-release-binaries#configuration).
Please take a look at the next sections to understand what can/must be changed:

> **Current deployments:** Prefer the maintained
> [Docker deployment guide](https://github.com/softwaremagico/KendoTournamentManager/blob/main/docker/README.md)
> and the matching [Compose examples](https://github.com/softwaremagico/KendoTournamentManager/tree/main/docker-examples).
> The manual localhost edits below are historical and may not match the current Compose files or browser security
> requirements. Configure bootstrap credentials and unique secrets, and use HTTPS for non-local access.

## Using a custom domain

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
section [Using reverse proxy and SSL certificates](./Installation-using-docker#using-reverse-proxy-and-ssl-certificates).

The reverse proxy uses the SSL port, which is the default port for the HTTPS protocol. Therefore, you can access the tool through your domain using
`https://<your-domain>/`

## Using localhost

You can deploy the application in your desktop computer for testing it also with docker.
It is not recommended for a real environment but is an easy way to check the state of the art on this application and if
it fits to your needs or not.

> **Note:** When accessing the tool via the localhost configuration without a domain, your computer will be isolated,
> and certain features will be unavailable. Actions such as using QR codes to connect to scoreboards or operating
> multiple devices for each shiaijo will not work because they are unable to communicate with your server.

On `docker/.env` set:

```
machine_domain=localhost
[...]
#Frontend
protocol=http
websocket_protocol=http
``` 

For an isolated localhost trial, browsers may treat `http://localhost` as a secure context. This exception does not
generally apply to a LAN IP address or remote HTTP host. Current browser sessions use `Secure` cookies: use HTTPS
for access from other devices and verify camera, QR and WebSocket access in the target browsers.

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

For the subsequent steps, you may opt to either utilize the reverse proxy or remove it in order to execute the tool on localhost.

### Utilizing localhost with a reverse proxy

Should you wish to maintain the reverse proxy operational, it is necessary to configure it to avoid using certificates and HTTPS connections.
Remove all SSL configurations from the reverse proxy by commenting out the relevant line in `/docker/traefik/Dockerfile`.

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

This adjustment will ensure that Traefik disregards any SSL connections.

An example of the final result can be
found [here](https://github.com/softwaremagico/KendoTournamentManager/tree/main/docker-examples/localhost-with-reverse-proxy).

### Utilizing localhost without a reverse proxy

Alternatively, you may choose to bypass the reverse proxy configuration entirely and access the containers directly.
To do so, expose port `8080` and add the container to the `external` network.

```
  kendo-tournament-rproxy:
      [...]
      networks:
      - containers
      - external
      ports:
      - "8080:8080"
      [...]
```

We would like to express our gratitude to user [dim-geo](https://github.com/softwaremagico/KendoTournamentManager/pull/586) for providing this straightforward
approach.

An example of this configuration can be
found [here](https://github.com/softwaremagico/KendoTournamentManager/tree/main/docker-examples/localhost-without-reverse-proxy).

#### Final steps with or without a reverse proxy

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

Finally, deploy the application using the usual `docker-compose` command:

```
docker-compose build && docker-compose up -d
```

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

### Utilizing Localhost with the Latest Code

You may compile the most recent version of the tool if you prefer not to wait for the next official release.
Should you wish to operate it within a Docker container, you must directly include the compiled code and integrate it into the container.
An example is available at the following
link: [here](https://github.com/softwaremagico/KendoTournamentManager/tree/main/docker-examples/localhost-without-reverse-proxy).

### Troubleshooting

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

Set `jwt_secret` to a unique, long random secret. It signs JWTs and invitations, but does not encrypt network
traffic; use HTTPS. The maintained Compose stack requires this value. In a backend configuration where it is
allowed to be empty, a random secret is generated on each start, invalidating existing sessions and invitations.

`database_encryption_key` protects supported sensitive fields, not the entire database. Choose a long random key
for a new deployment, keep it secret and back it up securely. An empty value disables field encryption.
Preserve the existing key when upgrading: changing or clearing it does not migrate existing records and can make
them unreadable. Back up and test any key migration before applying it.

# Using REVERSE PROXY and SSL certificates

Currently, we are using Traefik that handles the SSL certificate generation.
No extra action is needed if you have your own domain.
Wait for a few minutes and ensure that your domain is redirected to this application and Traefik will handle it.

### Changing Traefik dashboard password

The maintained Compose configuration requires an administrator-provided `TRAEFIK_BASIC_AUTH_USERS` hash;
there is no safe universal dashboard password. Generate a unique credential before exposing the service, and
restrict network access to the dashboard and API documentation.
For this purpose, you can use `htpasswd` tool on a
Unix system:

```
htpasswd -nB -C 12 admin
```

Put the complete generated `admin:...` value in `TRAEFIK_BASIC_AUTH_USERS` in the deployment's `.env`, keeping
that file private. Recreate the affected services using the deployment's Compose configuration. See the
[maintained dashboard instructions](https://github.com/softwaremagico/KendoTournamentManager/blob/main/docker/README.md#traefik-dashboard)
for details.
