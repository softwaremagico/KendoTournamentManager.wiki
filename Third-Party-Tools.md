# Third-Party Licenses

This software has been developed with the assistance of the following third-party libraries and tools.

## Backend

The backend is implemented in Java (17+) with Spring Boot 3 and uses the following libraries:

* [Spring Boot](https://spring.io/projects/spring-boot): Framework for developing the application as a web-based tool. (Apache License v2).

* [Hibernate](https://hibernate.org): Used for database persistence and ORM. (Apache License v2).

* [EhCache](https://www.ehcache.org): Second-level Hibernate cache to enhance performance. (Apache License v2).

* [OpenPDF](https://github.com/LibrePDF/OpenPDF): Used for PDF generation (score sheets, rankings, accreditations, diplomas). (LGPL-2.1 License).

* [Apache Batik](https://xmlgraphics.apache.org/batik): Applied for SVG image manipulation tasks (accreditation generation). (Apache License v2).

* [Qr Code with logo](https://github.com/SimonScholz/qr-code-with-logo): QR code generator used for guest and participant access tokens. (Apache License v2).

* [JJWT](https://github.com/jwtk/jjwt): JWT creation and validation for REST API authentication. (Apache License v2).

* [SpringDoc / OpenAPI 3](https://springdoc.org): Interactive Swagger UI and OpenAPI specification generation. (Apache License v2).

## Frontend

The frontend is built with **Angular 15 LTS** and incorporates the following libraries:

* [Wizardry Theme](https://github.com/BiiT-Solutions/WizardryTheme): Angular frontend theme developed by BiiT Solutions, providing the base UI components and layout. (AGPLv3 License).

* [Angular Material](https://material.angular.io): Material Design component library for Angular. (MIT License).

* [Transloco](https://github.com/jsverse/transloco): Internationalisation (i18n) library supporting multiple languages. Community translations are managed on [Weblate](https://hosted.weblate.org/engage/kendotournamentmanager/). (MIT License).

* [@stomp/rx-stomp](https://www.npmjs.com/package/@stomp/rx-stomp): STOMP over WebSockets client for real-time score synchronisation. (Apache License v2).

* [jsPDF](https://www.npmjs.com/package/jspdf): Client-side PDF generation for ranking and results export. (MIT License).

* [ngx-webcam](https://github.com/basst314/ngx-webcam): Webcam access for capturing participant photos directly in the browser. (MIT License).

* [dom-to-image](https://github.com/tsayen/dom-to-image): Converts DOM nodes to images for QR code and diploma generation. (MIT License).
