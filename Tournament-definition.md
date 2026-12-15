Within this software platform, a tournament is defined as any form of competition involving multiple teams, each
consisting of one or more competitors, engaging in confrontations.
These tournaments may vary in rules and formats, such as leagues, championships, kachinuki, and others.

# How to define a tournament

The process of adding a new tournament is efficient and straightforward.
To do so, simply access the `Competitions` option located in the top menu to navigate to the tournaments interface.
Once there, proceed by clicking on the `+` icon to initiate the addition of a new tournament.

<p align="center">
	<img src="./images/LeagueGeneration.gif" width="1200" alt="League Generation"> 
</p>

> 🎬 **GIF walkthrough:** In **Competitions**, click **Add**, enter the tournament name, select **League (Saotori shiai)** and click **Save**.

## Tournaments table icons

Actions depend on your permissions. Except for adding, select the relevant tournament first; editing and
most actions require exactly one selection. See [table controls](./Controls#tables) for sorting and filtering.

| Icon | Action |
|---|---|
| <img src="./icons/plus.svg" width="24" alt="Add"> | Create a tournament using the form described below. |
| <img src="./icons/minus.svg" width="24" alt="Delete"> | Delete selected tournaments after confirmation. |
| <img src="./icons/edit.svg" width="24" alt="Edit"> | Edit an unlocked tournament and its options. |
| <img src="./icons/tournament-images.svg" width="24" alt="Images"> | Manage the selected [tournament pictures](#tournament-pictures). |
| <img src="./icons/clone.svg" width="24" alt="Clone"> | Clone the selected tournament after confirmation. |
| <img src="./icons/card.svg" width="24" alt="Roles"> | Open [role assignment](#assigning-roles). |
| <img src="./icons/team.svg" width="24" alt="Teams"> | Open [team creation](#team-creation). |
| <img src="./icons/fight.svg" width="24" alt="Fights"> | Open the tournament's matches and [execution view](./Tournament-execution). |
| <img src="./icons/lock.svg" width="24" alt="Lock"> / <img src="./icons/unlock.svg" width="24" alt="Unlock"> | Lock or unlock the selected tournament. Locking also revokes [guest access](./Extra-features#public-access). |
| <img src="./icons/registration.svg" width="24" alt="Registration"> | Generate a [self-registration invitation](./Tournament-Self-Registration#generating-the-invitation); unavailable for locked tournaments. |
| <img src="./icons/bar_chart.svg" width="24" alt="Statistics"> | Open [tournament statistics](./Statistics#tournament-statistics). |
| <img src="./icons/qr_code.svg" width="24" alt="Guest QR code"> | Generate a QR code for [public access](./Extra-features#public-access); unavailable for locked tournaments. |
| <img src="./icons/badge.svg" width="24" alt="Accreditations"> | Select roles and download [accreditations](./Support-PDF-Files#accreditations). |
| <img src="./icons/diploma.svg" width="24" alt="Diplomas"> | Select roles and download [diplomas](./Support-PDF-Files#diplomas); unavailable for locked tournaments. |
| <img src="./icons/blog.svg" width="24" alt="Publish results"> | Download code for [publishing results](./Support-PDF-Files#publishing-your-tournaments-results-on-a-webpage); requires a locked tournament. |
| <img src="./icons/zip-file.svg" width="24" alt="ZIP"> | Download the tournament lists as a ZIP archive. |

The options include:

**Tournament Name:** Specify a name to identify this tournament.

**Tournament Type:** Determine the format in which the tournament will be conducted. Refer to
the [next section](./Tournament-definition#types-of-tournament)
for more details.

**Number of Shiaijos:** If multiple shiaijos are available, indicate the total number here.

**Match Size:** Specifies the total number of participants per team competing in each match.

**Team Size:** Defines the maximum number of members allowed on a team.

**Score Rules:** Describes how the winner will be determined.

**Duels Duration:** Sets the maximum time allowed for a fight if no winner is decided within that period.

Please note, if the team size exceeds the match size, additional team members will serve
as [substitutes](./Tournament-execution#substitutes) and will not
participate in fights unless their order is changed to allow them to compete.

Tournament-specific options appear in this same form when you select a tournament type.
Configure them before saving; the tournament is saved first, followed by its options.
When editing a tournament, you can change its options in the same form without opening a separate dialog.

## Types of tournament

A diverse array of tournament types is available for selection based on specific requirements.

### Championship (Senshuken)

For instance, a Championship entails a traditional bracket-style tournament structure where teams are divided into
groups.
Winners from each pool progress through a tree format, competing against other teams that advance along different
branches.
The pinnacle of this structure culminates in the final match to determine the champion.

During the initial phase of the championship, when there are only two teams in each pool,
matches are generated using a *tentori shiai* mode.
However, if a pool contains more than two teams, *saotori shiai* is used to generate the matches if
the [default configuration](./Tournament-Championship#options) is not changed.

To illustrate visually:
![Tournament Tree](./Diagrams/TournamentBrackets.svg)

The groups depicted on the left side hosting three teams each represent a league format.
Further details regarding how these groups are determined will
be [provided subsequently](./Tournament-Championship#options).

See [Championship details and options](./Tournament-Championship).

### League (Saotori shiai)

In this particular type of tournament, all participating teams face off against one another.
It is crucial to note that this format may consume significant time due to its comprehensive nature.
For estimation purposes: In a league with `t` number of teams, the total number of matches can be calculated using the
formula `t*(t-1)/2`.
For example, 5 teams would result in 10 matches.
If each match comprises three individual duels, this equates to 30 duels.
At 2 minutes per duel, the fighting time is approximately 1 hour on one shiaijo; allow additional time for
protocols and preparation. Six teams produce 15 matches and 45 duels, or 1.5 hours of fighting time at the same rate.

See [League details and options](./Tournament-League).

### Swiss System

In a Swiss-system tournament, teams are paired round by round according to their accumulated performance.
No team is eliminated after a loss; the tournament continues for the configured number of rounds.
See [Swiss details, scoring, byes, and options](./Tournament-Swiss) for the full rules and examples.

### Kachinuki

Kachinuki is a competition in which a participant, while prevailing in bouts, remains on the shiaijo to face the next
challenger.
Referred also as the "king of the mountain" or "king of the hill".

See [Kachinuki details and options](./Tournament-Kachinuki).

### Loop (Saotori shiai without rest)

In a loop tournament, a kendoka competes against all other kendokas regardless of wins or losses.
For instance, in an eight-competitor tournament, the first competitor engages in seven consecutive matches without
breaks.
Subsequently, the second contender participates in another seven successive bouts, and so forth.

See [Loop details and options](./Tournament-Loop).

### Senbatsu

In a Senbatsu tournament, also known as Senbatsu shiai, participants are ranked based on their abilities,
with those exhibiting higher skills positioned at the top.
This ranking resembles a "ladder" that competitors must ascend to achieve victory.
Matches are conducted by the lowest-ranked competitor, who selects an opponent for their fight.
This competitor can only challenge someone positioned within a specified distance above them,
referred to as challenge distance, which can be adjusted for each tournament.
If the challenger wins, they take the place of the defeated opponent;
there are no draws allowed, and winning is necessary for replacing the challenged competitor.
The loser is then eliminated from the tournament.
Following this match, a new bout begins with the next competitor at the bottom of the ladder,
continuing until only one team remains.

The structure of this tournament emphasizes competitors with lower rankings since they are likely to engage in more
matches if successful.
Each participant will compete in at least one fight and potentially up to as many matches as there are teams minus one.
In this context, where `t` represents the number of teams, the total number of matches can be calculated using the
formula `t-1`.
This format allows for a quick progression through rounds and is well-suited for accommodating a large number of
competitors.

See [Senbatsu details and options](./Tournament-Senbatsu).

### Dethrone the King tournament

A sorting tournament is a competitive event where participants strive to secure the highest rankings.
Typically, competitors are arranged according to their previous standings, beginning with those ranked highest.
Each competitor faces off against the next until they are defeated.
In the initial round, one participant will emerge as the first-place winner,
followed by subsequent rounds to determine second place, third place, and so on.
Basically, at the initial round, a king will be declared as the tournament winner.
However, the tournament will continue, with subsequent rounds determining the hierarchy among the vassals based on the
outcomes of previous rounds.
In this tournament, where we call `t` as the number of teams,
the total number of matches can be calculated using the formula `t*(t-1)/2`.

This format tends to produce a significant number of matches among high-ranked competitors while fewer matches occur at
lower ranks, depending on their performance.
More experienced competitors will engage in multiple consecutive matches, beginning with the most challenging ones.
This setup provides an advantage to less experienced competitors, as their opponents are likely to be fatigued.

[Reversing the team's order](./Matches-generation#reverse-order)
allows less skilled participants to take advantage of numerous training opportunities,
while more skilled competitors mainly concentrate on maintaining their positions.

The tournament is inspired by the "Koten shiai" method and incorporates principles from the
[bubble sort](https://en.wikipedia.org/wiki/Bubble_sort) algorithm.
In the initial iteration, this game mode functions as a standard "Koten shiai" mode until a king is established.
Additional iterations are included to create a comprehensive ranking that organizes all participants based on their
skill levels.

After the conclusion of the matches, all competitors will be ranked based on their performance,
with the top performer designated as the "king," followed by others in descending order of their performance.

See [Dethrone the King details and options](./Tournament-Dethrone-the-King).

### Custom

No specific regulations are imposed here, allowing for flexibility in match arrangements according to preferences.

See [Custom tournament details](./Tournament-Custom).

## Tournament-specific options

Where a tournament type has configurable properties, its fields appear in the main tournament form when that type is
selected. Configure them before saving or edit them later in the same form. For details, see:

* [Championship details and options](./Tournament-Championship)
* [League details and options](./Tournament-League)
* [Swiss details and options](./Tournament-Swiss)
* [Kachinuki details and options](./Tournament-Kachinuki)
* [Loop details and options](./Tournament-Loop)
* [Senbatsu details and options](./Tournament-Senbatsu)
* [Dethrone the King details and options](./Tournament-Dethrone-the-King)
* [Custom tournament details](./Tournament-Custom)

# Scoring Rules

Various methods exist for determining how to classify teams within your tournament structure.
Based on my experience, these methods may slightly differ across different clubs; therefore, I suggest choosing what
best suits your specific circumstances.

* In the Classic format, the winner is determined by the number of matches won.
  In case of a tie in match wins, the decision is based on won fights.
  If there is still a tie, hits are taken into consideration while draw matches or fights are not considered.

* In the European format, the winner is decided by the number of matches won.
  If there is a tie, draw matches come into play.
  If another tie occurs, a similar process is followed for fights.
  In the case of equal wins in both matches and fights, hits are then counted.
  If there is also a tie, the lower number of hits lost wins.

* For International competitions, the winner is determined by the number of matches won.
  In case of a tie in match wins, draw matches are taken into account.
  If there's still a tie, won fights are considered next.
  Should a further tie persist, hits are counted.
  Please note that, unlike the European format, draw duels are not considered, neither lost hits are counted.

* Victory over tie.
  Victory is determined by the total number of matches won.
  In the event of a tie, the number of fights won will be considered.
  If a tie persists, the number of hits will be taken into account.
  Should a tie still remain, drawn matches will be evaluated, followed by drawn fights if necessary.

* Under Custom rules, users have the flexibility to create their own scoring system by assigning weights to winning and
  drawing elements to suit their preferences.
  Still, matches score takes precedence over fights, and fights score over hits.

> **Tip:** If you are uncertain about which scoring method is most suitable for your situation,
> I recommend to start with the *International score*, as it is the most widely adopted.

### Example of scoring rules

Selecting the appropriate scoring rules is essential for the successful management of your tournament,
as different scoring systems can significantly influence its outcome.
To illustrate how the score can affect your tournament, let us examine the final team standings under various scoring
systems for the same tournament.
Please refer to the following example:

Imagine a pool from a tournament with four teams. And the final values are:

| Team 1    |   |   |   |   |   | Team 2  |
|-----------|---|---|---|---|---|---------|
| Sempronio | M | M |   |   |   | Zutano  |
| Tizio     |   |   | X |   |   | Fulano  |
| Caio      |   | K | X | M |   | Mengano |

| Team 1    |   |   |   |   |   | Team 3 |
|-----------|---|---|---|---|---|--------|
| Sempronio | M | K |   | M |   | Harry  |
| Tizio     |   |   |   | K |   | Tom    |
| Caio      |   | D | X | M |   | Dick   |

| Team 4  |   |   |   |   |   | Team 3 |
|---------|---|---|---|---|---|--------|
| Paul    | M | M |   | K |   | Harry  |
| Pierre  | M | K |   | D |   | Tom    |
| Jacques |   |   | X |   |   | Dick   |

| Team 4  |   |   |   |   |   | Team 2  |
|---------|---|---|---|---|---|---------|
| Paul    |   |   |   | M |   | Zutano  |
| Pierre  |   |   |   | M |   | Fulano  |
| Jacques |   |   |   | M |   | Mengano |

| Team 3 |   |   |   |   |   | Team 2  |
|--------|---|---|---|---|---|---------|
| Harry  |   | M | X | M |   | Zutano  |
| Tom    |   | M |   |   |   | Fulano  |
| Dick   |   |   | X |   |   | Mengano |

| Team 4  |   |   |   |   |   | Team 1    |
|---------|---|---|---|---|---|-----------|
| Paul    | M | M | X |   |   | Sempronio |
| Pierre  |   | M | X | M |   | Tizio     |
| Jacques |   |   | X |   |   | Caio      |

With a total of:

| Team  | Won Matches | Draw Matches | Won Fights | Draw Fights | Hits |
|-------|-------------|--------------|------------|-------------|------|
| Team1 | 1           | 1            | 2          | 5           | 7    |
| Team2 | 1           | 0            | 3          | 4           | 5    |
| Team3 | 1           | 1            | 2          | 4           | 7    |
| Team4 | 2           | 0            | 3          | 3           | 7    |

So, depending on the scores rules selected, the final classification will be:

**Classic**

| Classification | Won Matches | Won Fights | Hits |
|----------------|-------------|------------|------|
| Team4          | 2           | 3          | 7    |
| Team2          | 1           | 3          | 5    |
| Team1  - Team3 | 1           | 2          | 7    | 

There is a tie between Team1 and Team3 for the 3rd place. If needed, it must be resolved.

**European**

| Classification | Won Matches | Draw Matches | Won Fights | Draw Fights | Hits | Hits Lost |
|----------------|-------------|--------------|------------|-------------|------|-----------|
| Team4          | 2           | 0            | 3          | 3           | 7    | 6         |
| Team1          | 1           | 1            | 2          | 5           | 7    | 7         |
| Team3          | 1           | 1            | 2          | 4           | 7    | 8         |
| Team2          | 1           | 0            | 3          | 4           | 5    | 5         |

**International**

| Classification | Won Matches | Draw Matches | Won Fights | Hits |
|----------------|-------------|--------------|------------|------|
| Team4          | 2           | 0            | 3          | 7    |
| Team1 - Team3  | 1           | 1            | 2          | 7    |
| Team2          | 1           | 0            | 3          | 5    |

There is a tie between Team1 and Team3. If needed, it must be resolved. Compared with the *Classic* classification, now
they have a tie for the 2nd place.

**Victory over tie**

| Classification | Won Matches | Won Fights | Hits | Draw Matches | Draw Fights |
|----------------|-------------|------------|------|--------------|-------------|
| Team4          | 2           | 3          | 7    | 0            | 3           |
| Team2          | 1           | 3          | 5    | 0            | 4           |
| Team1          | 1           | 2          | 7    | 1            | 5           |
| Team3          | 1           | 2          | 7    | 1            | 4           |

**Custom**

For this illustrative example, set both **points per victory** and **points per draw** to 1.
The same weights apply at both levels: match score = won matches + drawn matches, and duel score = won duels +
drawn duels. Compare match score first, then duel score, then hits. For example, Team 1 has 1 win and 1 draw
for 2 match points, and 2 wins and 5 draws for 7 duel points. These weights are illustrative, not a recommendation
for an actual tournament.

| Classification | Score by Matches | Score by Fights | Hits |
|----------------|------------------|-----------------|------|
| Team1          | 2                | 7               | 7    |
| Team3 - Team4  | 2                | 6               | 7    |
| Team2          | 1                | 7               | 5    |

There is a tie between Team3 and Team4 for the 2nd place.

#### Conclusion

As demonstrated in the previous example, selecting different scoring systems can significantly influence the results of
your tournament.
It is essential to select the system that best aligns with your tournament's requirements and to ensure that all
participants are fully informed of the scoring
rules prior to commencement.

## Tournament pictures

At a tournament, there are four images that can be personalized:

1. Accreditation Background: This image is displayed when you print
   the [accreditations](./Support-PDF-Files#Accreditations)
   and use them at your tournament event.
2. Accreditation Photo: This is the default image for an accreditation if a participant does not have
   a [picture](./Adding-participants#Pictures) defined.
3. Diplomas Background: This image appears when printing
   [diplomas](./Support-PDF-Files#Diplomas) for all
   participants.
4. Banner: A small space where you can showcase logos from sponsors. This image also appears on each accreditation.

To customize these images, select the tournament in the tournaments table and click the `Camera` icon in the table toolbar.
This icon is disabled until exactly one tournament is selected, so you can set the images right after creating the tournament
without opening its edition window first. The `Images` button inside the tournament edition window remains available as an
alternative. Choose the specific option you wish to modify.

<p align="center">
	<img src="./images/TournamentPictures.png" width="800" alt="Tournament pictures"> 
</p>

In the top right corner, there are three buttons available: one allows you to upload a file from your device to replace
the default image, the second lets you preview the final result, and the third enables you to remove the image and
revert to the default one.

# Assigning roles

Once you have set up the structure of your tournament, it's time to designate participants to their roles.
Various roles are available, with `competitor` being the key role as it is the only one permitted to be part of a team.

To assign participants, click on the icon resembling a kendoka ID card.
Here, you will find a list of all available participants in the system, and you can easily drag and drop each one into
their respective roles.

<p align="center">
	<img src="./images/RoleAssignation.gif" width="1200" alt="Role assignation"> 
</p>

> 🎬 **GIF walkthrough:** Select the tournament and open **Role**. Click four participants in the list to assign them as competitors, then click **Close**.

You can also filter by name, last name, or club to locate a specific participant.

Roles such as Referee, Press, Volunteer, and Organizer are solely used when creating tournament lists and
[accreditations](./Support-PDF-Files#Accreditations);
they do not impact the actual tournament within the application.

## Fights and Time estimation

Upon assigning roles, an approximate time estimation for the league will appear at the top.
This estimation considers factors like the number of competitors, team size for the tournament, and average duration of
past fights.

<p align="center">
	<img src="./images/Time Estimation.png" width="250" alt="Time estimation"> 
</p>

In this case study where no previous tournaments exist, the estimation shows 0 seconds. However, after multiple
tournaments have been completed, more accurate estimations will be provided.

## Download Role List

You can download all assigned roles in a PDF format suitable for printing purposes.

# Team creation

It's essential to allocate competitors into teams even if each team consists of just one competitor.
To do this, select the icon featuring three kendokas.
Similar to managing roles, a window will appear to assist in defining teams efficiently.

To the left, you will find all participants who are available to take on the role of a competitor.
You can easily move them into different teams by dragging and dropping.
Each team can consist of multiple positions, enabling you to set the order in which members appear within the team.
Make sure to place the competitors in the desired order within their respective teams.

> **Tip:** Teams do not have to be of equal size, but teams with fewer members may face greater challenges in winning.

On the right side, you will see a list of teams.
Here, you can add extra teams as needed, remove existing ones, or modify team names by clicking on them.

<p align="center">
	<img src="./images/TeamCreation.gif" width="1200" alt="Team generation"> 
</p>

> 🎬 **GIF walkthrough:** With the tournament selected, open **Teams** and click **Auto**. The assigned competitors are distributed into teams; review the result and click **Close**.

You also have two additional options: a `wizard` button that automatically generates teams for you and a `random` button
that creates completely random teams.

> **Tip:** The `wizard` button will handle team generation for you.
> If the tournament requires single-member teams, it will create them accordingly and name each team after its sole
> member.
> For tournaments allowing larger teams, it aims to form balanced teams based on individual statistics.

Once a competitor is assigned to a team, their role cannot be changed.
Similarly, once a team is assigned to a match, it cannot be altered.

## Substitutes

When the size of your team exceeds the match size defined in
the [tournament generation](./Tournament-definition#how-to-define-a-tournament),
some team members will not take part in the matches.
These non-participating members are indicated by a different color on the team selector for easy identification.
For example, consider a tournament where the `match size` is three and the `team size` is five:

<p align="center">
	<img src="./images/Substitutes.png" width="600" alt="Substitutes"> 
</p>

Note that these members will only compete if you later modify
the [member's order](./Tournament-execution#change-team-members-order).

## Download Team List

You have the option to download all defined teams as a
printable [PDF document](./Support-PDF-Files#team-list) for
your convenience.

## Adding Teams via CSV

To efficiently add a large number of teams or to import them from an external system, you may utilize CSV files for this
purpose.
CSV files are plain text documents that store tabular data. This importer separates fields with semicolons (`;`),
and each record is placed on a separate line.

The first line of the file must specify the fields to be inserted along with their order.
For team insertion, the header should be:
`#name;tournament;member1;member2;member3;member4;member5;member6;member7;member8;member9`.
The first line is used as the header. Names are case-insensitive, may be reordered and may start with `#`.
Do not put semicolons inside field values: quoting does not protect them from the importer.

> **Warning:** Importing a team whose name already exists in the tournament updates that team. Check the file before
> importing. A team may have fewer members than the configured maximum, but exceeding it produces an error.

An example of a CSV file is provided below:

```
#name;tournament;member1;member2;member3;member4;member5;member6;member7;member8;member9
team1;CsvTournament;00000001;00000002;00000003;
team2;CsvTournament;00000011;00000012;00000013;
team3;CsvTournament;00000021;00000022;00000023;
```

And, if on the UX the tournament is already selected, you can use directly:

```
#name;member1;member2;member3;member4;member5;member6;member7;member8;member9
team1;00000001;00000002;00000003;
team2;00000011;00000012;00000013;
team3;00000021;00000022;00000023;
```

In this example, participant IDs are used to determine the member order.
Currently, the CSV importer supports a maximum of nine members per team, thus larger teams cannot be accommodated.
It is permissible to omit any unnecessary members from the team, as demonstrated in the example above.
Create the participants first and verify each ID card: an unknown ID cannot be resolved and is not added as a
member. The importer adds the competitor role to team members when needed. Review the resulting teams and member
order after import.

Since version 2.19.0, there is a dedicated option available for uploading CSV files when adding new teams.

<img align="middle" src="./images/CSV-Teams.png" width="797" alt="Creating a club"> 

Upon selecting this option, the system will search for files with the '.csv' extension.
Therefore, please ensure that your file has the correct extension before proceeding.

> **Tip:** You can create Excel spreadsheets with the appropriate columns and customize them with your corporate
> identity.
> These spreadsheets can be shared with any club participating in your tournament.
