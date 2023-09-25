The program is divided logically in two parts:

1. Data Registration. Registration must only done one time for each element. 
2. Running a Tournament. Each time you want to run a tournament, you need to create and configure it. 

## Data registration

Before creating a league, you should put into the database all the participants, clubs, teams and other necessary data. Everything not included will not exist for the program. 

![Data Registration](https://github.com/softwaremagico/KendoTournamentManager/wiki/Diagrams/Data%20Register.svg)

Usually, from a clean installation, you need to define first your club. A club is an organization where a set of participants belong to. Typically a club consist of a name, and an address. 

Later when a new member joins to a club, you need to reflect this changed and add the new member as a participant on this software. Add all members from your club. Not only the ones that practice kendo but anyone that will be related to a tournament with one role or other, as also in lot of cases can be reflected on the software. 

## Adding and running a Tournament

First teams, league structure, matches and other details should be decided beforehand. Later the matches are solved and a screen would be filled out with the different scores obtained in the league. The results will generate the different matches if needed depending on the tournament. At the end you can extract the ranking, a list of results and much more on the tournament context or the competitor context. 
 
![Running a Tournament](https://github.com/softwaremagico/KendoTournamentManager/wiki/Diagrams/Running%20a%20Tournament.svg)

