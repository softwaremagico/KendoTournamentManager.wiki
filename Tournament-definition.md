On this software, we call a tournament any kind of confrontation where multiple teams (composed by one or more
competitors) fight each other. The tournament can have different rules and shapes: league, championship, kachinuki, ...

# How to define a tournament

Adding a tournament is quick and easy.
Select the option `Competitions` on the top menu to navigate to the tournaments' view.
Here, as usual, press the `+` icon to add a new tournament.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/LeagueGeneration.gif" width="800" alt="League Generation"> 
</p>

## Types of tournament

There are multiple kinds of tournaments. You can select any of them depending on your needs.

### Championship

Championship is the typical tournament bracket, where you have multiple groups. From each group a winner will advance in
a tree, fighting other teams that cross it in any branch. On the top of the tree you have the final match, where a
champion will be selected.

As a picture is worth a thousand words:
![Tournament Tree](https://github.com/softwaremagico/KendoTournamentManager/wiki/Diagrams/TournamentBrackets.svg)

The groups on the left, where three teams are hosted, are resolved as a league. How these groups are defined will be
explained later.

### League

This tournament is where all teams fight each other.
Be careful as this can take quite long.
To have an estimation, the number of fights in a league is: $(t*(t-1))/2 where 't' is the number of teams.
That means that 5 teams are 10 matches. If each team is composed by three participants, that makes a total of 30 fights.
If each fight has an average duration of 2 minutes, we are talking about 1 hour, plus protocol, preparation, etc. If we
are talking about six teams, is 1 hour and a half, etc.

### Kachinuki

Also known as "king of the mountain," kachinuki is a tournament where, meanwhile,
a competitor is winning the fights, remains on the shiaijo and continues to fight against the next adversary.

### Loop

Loop tournament is when a kendoka fights against all other kendokas despite if win or loses.
That means that if eight competitors are present in this tournament,
the first competitor will perform seven fights in a row without resting.
Next, the second competitor will perform another seven fights in a row, etc.

### Custom

There are no rules here, and you can add any match as you wish.

## Tournament options

Depending on the selected type of tournament, you have different options to customize more the tournament.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/TournamentOptions.gif" width="800" alt="Tournament's options"> 
</p>

Options are only enabled when you have already saved the tournament. That means that you must first create the
tournament, and later edit it again to set the options.

### Championship options

* Generate the maximum number of matches. If selected will generate a complete league, where all teams fight each other.
  If not selected, each team will fight only the next one and the previous one (only two matches by team).

* The First team will be the first out when generating the match. For a league of three teams, if this options is not
  selected, the matches will have the next order: team1 - team2, team3 - team2, team3 - team1. Where team2 remains after
  the first match. If this option is selected, the team that will remain on the shiaijo will be team1, generating the
  matches as follows: team1 - team2, team1 - team3, team2 - team3.

### League options

* The First team will be the first out when generating the match. For a league of three teams, if this options is not
  selected, the matches will have the next order: team1 - team2, team3 - team2, team3 - team1. Where team2 remains after
  the first match. If this option is selected, the team that will remain on the shiaijo will be team1, generating the
  matches as follows: team1 - team2, team1 - team3, team2 - team3.

### Kachinuki options

* Draw resolution. If a draw occurs in a match, this option defines how it is resolved. By default, both teams are
  disqualified, but you can select if the king remains on the shiaijo or the new team will remain.

### Loop options

* Avoid duplicated matches. To speed up the tournament, you can avoid matches between teams that have already fought
  each other. That means that if eight competitors are present in this tournament, the first competitor will perform
  seven fights in a row without resting. Next, the second competitor will perform only six fights in a row (as has
  already fought against the first competitor). The third competitor will perform only five fights in a row (as has
  already fought against the first and the second competitor), etc.

### Custom options

No options are available for this tournament.

## Scoring Rules

You have some options of how you can resolve the classification of the teams in your tournament. From my experience, it
can be slightly different among different clubs, therefore, I let you choose the best that suites your case:

* Classic: Winner is obtained by won matches, and if there is a tie on the number of matches won, by the won fights.
  Also, if there is another tie, hits are taken into account. Draw matches or draw fights are ignored.

* European: Winner is obtained by won matches. If there is a tie, then draw matches are counted. If there is also a tie,
  we use the same procedure with duels. If matches and duels won are also a tie, hits are counted.

* International: Winner is obtained by won matches. If there is a tie, then draw matches are counted. If there is also a
  tie, we count the won fights. If still there is a tie, first count the number of hits and if the tie is not solved,
  count the draw fights.

* Custom: you can define your own scoring system assigning a weight to win and draw elements.

# Assigning roles

After you have defined the structure of your tournament.
You need to assign which participant will help to it.
Multiples roles are available, where `competitor` is the most important one,
as is the only one allowed to be in a team.

Click on the icon that represents a kendoka Id Card.
Here you will see a list of all the available participants on the system,
and you can drag and drop each one in the desired role.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/RoleAssignation.gif" width="800" alt="Role assignation"> 
</p>

Remember that you can filter by name, lastname or club to search for a participant.

Referee, Press, Volunteer and Organizer roles are only used when generating the tournament lists, accreditation, etc.
But has no real use on the tournament inside the application.

### Fights and Time estimation

When you assign the roles, in the upper part, you will see a small estimation for the league.
The estimation is calculated by the number of competitors, the tournament team size, and the average time of any
previous fight:

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/Time Estimation.png" width="250" alt="Time estimation"> 
</p>

On the current example, as there is no previous tournament, the estimation is 0 seconds. But when you finish multiple
tournaments, you will have some better estimations here.

### Download Role List

You can download all defined roles as a PDF, a sheet in a format that you can print.

# Team creation

You must assign competitors into a team.
This action is also required despite if the teams have the size of one competitor.
Select the icon with the three kendokas, and similar to the role management,
a window that helps you to define the teams will pop up.

On your left, all participants that have the competitor's role are available.
You can drag and drop to the teams. A team will have multiple positions that allow you to define the member order on the
team. Please drop the competitor into the desired order of the team.

> **Tip:** It is not needed that all teams has the same size, but for a team that lacks some members will be harder to
> win.

On your right, you have the teams. You can add extra teams if needed, remove teams or change the team's name by clicking
into the team name.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/TeamCreation.gif" width="800" alt="Team generation"> 
</p>

You have two extra options, a `wizard` button that will generate the teams for you.
The other option is a `random` button that will generate complete random teams.

> **Tip:** The `wizard` button will generate the teams for you.
> If the tournament only allows teams with one member, > will generate the teams,
> assigning to the team name the name of the competitor.
> If the tournament allows bigger teams,
> will try to generate balanced teams based on the statistics of each competitor.

When you assign a competitor into a team, the role cannot be changed. And if a team is already assigned to a match, the
team cannot be changed neither.

### Download Team List

You can download all defined teams as a PDF, a sheet in a format that you can print. 



