# Third-Party Licenses

This software has been developed with the assistance of the following third-party libraries and tools.
Versions below describe the reviewed source checkout; deployed releases may differ. Consult
[`backend/pom.xml`](https://github.com/softwaremagico/KendoTournamentManager/blob/main/backend/pom.xml),
[`frontend/package-lock.json`](https://github.com/softwaremagico/KendoTournamentManager/blob/main/frontend/package-lock.json)
and each dependency's own license for the exact release and applicable terms. This is not an exhaustive license inventory.

## Backend

The reviewed backend is implemented in **Java 25** with **Spring Boot 4.1.2** and uses the following libraries:

* [Spring Boot](https://spring.io/projects/spring-boot) (`4.1.2`): Main framework for the backend application. (Apache License 2.0).

* [Hibernate ORM](https://hibernate.org) (via Spring Boot): Database persistence and ORM. (Apache License 2.0).

* [Ehcache](https://www.ehcache.org) (`3.12.0`, `jakarta` classifier): Second-level Hibernate cache. (Apache License 2.0).

* [OpenPDF](https://github.com/LibrePDF/OpenPDF) (`3.0.5`): PDF generation (score sheets, rankings, accreditations, diplomas). Check its distribution for applicable license terms.

* [Apache Batik](https://xmlgraphics.apache.org/batik) (`1.20`): SVG image manipulation for accreditations and QR assets. (Apache License 2.0).

* [QR Code with logo](https://github.com/SimonScholz/qr-code-with-logo) (`0.6.0`): QR code generation for guest and participant access tokens. (Apache License 2.0).

* [JJWT](https://github.com/jwtk/jjwt) (`0.13.0`): JWT creation and validation for REST API authentication. (Apache License 2.0).

* [SpringDoc / OpenAPI 3](https://springdoc.org) (`3.2.0`): Swagger UI and OpenAPI specification generation. (Apache License 2.0).

* [ModelMapper](https://modelmapper.org) (`3.2.8`): Entity/DTO mapping support. (Apache License 2.0).

* [MySQL Connector/J](https://dev.mysql.com/downloads/connector/j/) (managed by Spring Boot BOM): MySQL database connectivity. (GPL-2.0 with FOSS exception).

* [SLF4J](https://www.slf4j.org) (via Spring Boot): Logging facade. (MIT License).

* [Logback](https://logback.qos.ch) (via Spring Boot): Logging implementation. (EPL 1.0 / LGPL 2.1 dual license).

## Frontend

The reviewed frontend is built with **Angular 22** and incorporates the following libraries:

* [Angular](https://angular.dev) (`22.2.6` core packages): Frontend application framework. (MIT License).

* [Angular Material](https://material.angular.io) (`22.2.7`): Material Design component library for Angular. (MIT License).

* [Wizardry Theme](https://github.com/BiiT-Solutions/WizardryTheme) (`latest`): Angular frontend theme developed by BiiT Solutions, providing the base UI components and layout. (AGPLv3 License).

* [Transloco](https://github.com/jsverse/transloco) (`8.4.x`): Internationalisation (i18n) library supporting multiple languages. Community translations are managed on [Weblate](https://hosted.weblate.org/engage/kendotournamentmanager/). (MIT License).

* [@stomp/rx-stomp](https://www.npmjs.com/package/@stomp/rx-stomp) (`2.0.x`): STOMP over WebSockets client for real-time score synchronisation. (Apache License 2.0).

* [jsPDF](https://www.npmjs.com/package/jspdf) (`4.2.1`): Client-side PDF generation for ranking and results export. (MIT License).

* [ngx-webcam](https://github.com/basst314/ngx-webcam) (`0.4.1`): Webcam access for capturing participant photos directly in the browser. (MIT License).

* [dom-to-image](https://github.com/tsayen/dom-to-image) (`2.6.0`): Converts DOM nodes to images for QR code and diploma generation. (MIT License).

* [ngx-cookie-service](https://www.npmjs.com/package/ngx-cookie-service) (`22.0.0`): Browser cookie management for Angular. (MIT License).

## Infrastructure and Deployment

The project includes a Docker-based deployment stack with the following third-party tools:

* [Docker Engine / Docker Compose](https://www.docker.com): Container runtime and orchestration for local and production-like deployments.

* [Traefik](https://traefik.io/traefik/) (Docker service `kendo-tournament-rproxy`): Reverse proxy, TLS termination, and routing. (MIT License).

* [PostgreSQL](https://www.postgresql.org) (`19.0`, Docker image `postgres:19.0`): Default relational database for deployed environments. (PostgreSQL License).

