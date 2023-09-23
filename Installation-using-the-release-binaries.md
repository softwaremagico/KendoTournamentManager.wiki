Download the release you want to use from this git project. You will find two different files, one for the frontend and one for the backend. You need to deploy the frontend and the backend in two different server applications.

For the frontend you can use any web server you are familiar to (Apache, Nginx, ...). Simply uncompress the file kendo-tournament-frontend.zip on the server as a standard web page.

The backend is released as a standalone JAR file. You need Java JRE 17 or superior to run this application. You can execute it manually by typing the next command:

java -jar kendo-tournament-backend.jar 

Note that probably you need to configure the application. For this purpose, you can use any ZIP tool to open the jar file, and edit the file `BOOT-INF/classes/application.properties` as described on this [Readme](https://github.com/softwaremagico/KendoTournamentManager/blob/main/backend/README.md). Any change must be put inside the JAR file again to be used by the application.