Within this software platform, a tournament is defined as any form of competition involving multiple teams, each
consisting of one or more competitors, engaging in confrontations.
These tournaments may vary in rules and formats, such as leagues, championships, kachinuki, and others.

# How to define a tournament

The process of adding a new tournament is efficient and straightforward.
To do so, simply access the `Competitions` option located in the top menu to navigate to the tournaments interface.
Once there, proceed by clicking on the `+` icon to initiate the addition of a new tournament.

<p align="center">
	<img src="./images/LeagueGeneration.gif" width="800" alt="League Generation"> 
</p>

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
the [default configuration](./Tournament-definition#championship-options) is not changed.

To illustrate visually:
![Tournament Tree](./Diagrams/TournamentBrackets.svg)

The groups depicted on the left side hosting three teams each represent a league format.
Further details regarding how these groups are determined will
be [provided subsequently](./Tournament-definition#championship-options).

### League (Saotori shiai)

In this particular type of tournament, all participating teams face off against one another.
It is crucial to note that this format may consume significant time due to its comprehensive nature.
For estimation purposes: In a league with `t` number of teams, the total number of matches can be calculated using the
formula `$(t*(t-1))/2`.
For example, 5 teams would result in 10 matches.
If each team comprises three participants, this equates to 30 matches.
Assuming an average duration of 2 minutes per match implies approximately 1 hour for completion, accounting for
additional time for protocols and preparations.
Scaling up to six teams would extend this duration accordingly to 1 hour and a half.

### Swiss System

In a Swiss-system tournament, teams are paired round by round according to their accumulated performance.
Unlike elimination-based formats, no team is removed from the tournament after a loss.
All teams continue playing until the configured number of rounds is completed.

The system uses match points to group teams for the next round:

* Win: 3 points
* Draw: 1 point
* Loss: 0 points

When the number of teams is odd, one team receives a bye for that round.
The bye is assigned, when possible, to the lowest-ranked team that has not yet received one,
and it is scored as a win for pairing and ranking purposes.

By default, the number of rounds is calculated automatically from the number of teams
(using the smallest number of rounds that can cover all participants),
but this can be overridden from the tournament options.

### Kachinuki

Kachinuki is a competition in which a participant, while prevailing in bouts, remains on the shiaijo to face the next
challenger.
Referred also as the "king of the mountain" or "king of the hill".

### Loop (Saotori shiai without rest)

In a loop tournament, a kendoka competes against all other kendokas regardless of wins or losses.
For instance, in an eight-competitor tournament, the first competitor engages in seven consecutive matches without
breaks.
Subsequently, the second contender participates in another seven successive bouts, and so forth.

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
formula `$(t-1)`.
This format allows for a quick progression through rounds and is well-suited for accommodating a large number of
competitors.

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
the total number of matches can be calculated using the formula `$(t*(t-1))/2`.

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

### Custom

No specific regulations are imposed here, allowing for flexibility in match arrangements according to preferences.

# Tournament options

Various options are available to further tailor the tournament based on the chosen format.

<p align="center">
	<img src="./images/TournamentOptions.gif" width="800" alt="Tournament's options"> 
</p>

These options become accessible after saving the tournament initially.
Therefore, one must create and subsequently edit the tournament to apply these changes.

## Championship options

One such option is to `Generate the maximum number of matches`.
When selected, it will produce a comprehensive league where every team competes against each other.
Conversely, if not chosen, each team will only face its immediate predecessor and successor (resulting in two matches
per team).

Another customization choice called `Fist team will be the first out when generating the next match`
involves determining which team initiates the match sequence.
In a three-team league scenario, if this option is disregarded, matches will follow this pattern: Team 1 vs. Team 2,
Team 3 vs. Team 2, Team 3 vs. Team 1—leaving Team 2 on standby after the first bout.
However, when selected, Team 1 will persist on the shiaijo and matchups will unfold as follows: Team 1 vs. Team 2, Team
1 vs. Team 3, Team 2 vs. Team 3.

Starting from version `2.15`, a new feature has been introduced named `Resolve team byes as soon as possible`.
This option alters the algorithm responsible for creating the tournament's tree structure,
particularly in how it defines pools of matches.

Prior to this update, if the user-defined initial number of pools was not a power of two, some pools with only one
team would be included in the tree. In sports, this is called *byes*. Bye refers to a team
automatically advancing to the next round of tournament play without competing.
These lone teams could potentially end up in advanced stages of the tournament, even reaching the semifinals
unexpectedly.
This scenario might not always be desirable as it could lead to a team securing a medal without having to play a
crucial match.

By enabling this option, all pools without matches (*byes*) are guaranteed to be placed in the second phase of the
tournament,
away from its final stages.
However, this adjustment may result in more pools being formed with just one team each, subsequently eliminating any
possibility of a match taking place and increasing the number of byes.

To illustrate, let's consider a tournament with an initial setup of five pools.
Below is an example showcasing how the tree structure appears when the aforementioned option is **not** selected.

<p align="center">
	<img src="./images/GroupsOld.gif" width="800" alt="Groups generated prior version 2.15"> 
</p>

In this scenario, only five pools are formed in the second phase.
However, in the third phase, `Pool 3` consists of just one team, making it impossible to hold a match, and the team that
reaches this pool will become a *bye*.
Consequently, this team automatically advances to the semifinals and wins a medal, which may not be an ideal outcome
compared to the alternative.

<p align="center">
	<img src="./images/GroupsAsap.gif" width="800" alt="Groups generated after version 2.15"> 
</p>

Now, if the option is selected, phase two comprises eight pools.
Among these, only pools four and five have two teams each and thus will participate in matches.
The remaining teams in the other pools are byes and will progress automatically to phase 3.
Despite this structure, there are two notable benefits:

1. No team advances directly to the later stages of the tournament, preventing a team from potentially winning a medal
   without facing crucial matches.
2. Groups 4 and 5 are the exclusive ones with matches scheduled; however, they are assigned - whenever possible - teams
   that did not secure first place in their previous pool.
   This method only imposes penalties on teams that did not come out as the primary victors at the beginning.

It is essential to note that changing the setting to `Resolve team byes as soon as possible` after some
pools have already been created will result in those pools being deleted.

> **Tip:** If you decide to create a specific number of pools in the initial phase that is not a power of two, it's
> crucial to understand that there won't be an ideal solution available.
> The decision to choose any of the generation options mentioned earlier is up to you.
> If none of these options meet your needs, you might want to consider forming fewer pools with more teams and ensuring
> that the total number of pools in the first phase is a power of two.

> **Warning:** The system is tested until 16 pools. Avoid using a number of pools **higher than 16**.

### Changing the number of winners that passes the first level

In certain championships, it is preferable to advance two winners from the first pool.
This option can be selected when creating
the [matches from the tournament](./Matches-generation#changing-the-number-of-winners-that-passes-the-first-level).

### Customizing the bracket lines

If you prefer not to use the default groups, version `3.2.0` offers an option to customize your preferred groups and
bracket lines (arrows) distribution.
To do this, you need to provide a CSV file containing your desired configuration.
For example:

```
#source; winner; destination;
0;0;0;
0;1;0;
1;0;0;
1;1;1;
2;0;1;
2;1;1;
```

The first column should indicate the source pool of the bracket line,
the second column specifies the winner order (either 1st or 2nd participant in the ranking), and the third column
defines the destination pool.
Note that bracket lines can only be defined at the first level; those for subsequent levels will be calculated
automatically.

> **Tip:** The number of total pools will be determined based on your input. In the previous example, three pools will
> be available on the first phase and two
> pools will be available on the second phase.

Using this setup, the next championship will be structured accordingly:

<p align="center">
	<img src="./images/Custom%20Group%20Links%20Empty.png" width="800" alt="Tournament pictures"> 
</p>

When matches are generated and completed, the system will update the pools based on results, concluding the championship
as usual.

<p align="center">
	<img src="./images/Custom%20Group%20Links%20Resolved.png" width="800" alt="Tournament pictures"> 
</p>

In this example, only one match per pool occurs in the first phase, due to the limited number of teams assigned to each
pool.
However, according to the defined matchups, each pool will have three matches in the second phase because three teams
are present.

<p align="center">
	<img src="./images/Custom%20Group%20Links%20Fights.png" width="800" alt="Tournament pictures"> 
</p>

This simple example demonstrates how flexible this feature is. We encourage you to experiment with it and create any
combination that meets your requirements.

## League options

The initial team to be selected for the match will be the first one out.
In a league consisting of three teams, if this option is not chosen, the matches will proceed in the following sequence:
team1 vs. team2, team3 vs. team2, and team3 vs. team1, with team2 remaining after the initial match.
Opting for this selection will result in team1 remaining on the shiaijo, leading to matches as follows: team1 vs. team2,
team1 vs. team3, and then finally, team2 vs. team3.

## Kachinuki options

In case of a draw during a match, the resolution can be determined by selecting an option specifying how it should be
resolved. By default, both teams are disqualified; however, you have the choice to decide whether the king stays on the
shiaijo or if the last team takes their place.

## Senbatsu options

The sole customizable feature available in this tournament is the "Challenge distance."
This refers to the maximum distance from which a challenger can select an opponent.
In other words, a challenger may only challenge a competitor who is within this specified distance on the ranking
ladder.

## Dethrone the King Tournament options

When a draw occurs, you have the option to disqualify either the last team that entered the shiaijo or the first one.
However, unlike the Kachinuki option, there must always be a declared winner.

## Loop options

To expedite the tournament proceedings and prevent duplicated matches between teams that have already competed against
each other, there is an option available where competitors engage in consecutive fights without breaks based on their
previous matchups.
For instance, in a tournament with eight competitors present, the first competitor would participate
in seven consecutive fights initially without rest.
Subsequently, the second competitor would engage in six fights sequentially (having already faced off against the first
competitor), while the third competitor would partake in five
successive matches (having contested against both the first and second competitors), and so forth.

## Swiss options

The Swiss format includes three configurable options:

1. **Number of rounds**
  You can explicitly define the number of rounds to be played.
  If left empty, the application calculates it automatically based on the number of teams.
2. **Tie-break rule**
  When two or more teams end with the same match points, ranking order can be resolved using one of the supported
  Swiss tie-break systems:
  `Buchholz`, `Median Buchholz`, `Sonneborn-Berger`, `Direct Encounter`, or `Point Differential`.

  The available systems are interpreted as follows:

  * **Buchholz**: Sum of the match points achieved by all opponents faced by a team.
    A higher value indicates a stronger strength of schedule.
  * **Median Buchholz**: Same as Buchholz, but removing the lowest and highest opponent scores when possible.
    This reduces the impact of extreme results.
  * **Sonneborn-Berger**: Sum of defeated opponents' points, plus half of drawn opponents' points.
    It rewards wins against high-performing opponents.
  * **Direct Encounter**: Compares only the results among tied teams that faced each other.
    It prioritizes head-to-head performance inside the tie group.
  * **Point Differential**: Difference between points scored and points conceded across played fights.
    It rewards teams with stronger overall scoring margins.
3. **Avoid repeated pairings**
  When enabled (default), the pairing algorithm prevents teams from facing each other more than once whenever
  possible.
  If no valid pairing can be produced under that constraint, the system relaxes it to allow round generation.

### Swiss scoring examples (single-person teams)

The following examples use teams composed of one competitor each.

| Team | Competitor |
|------|------------|
| Team 1 | Bernard, Paul |
| Team 2 | Colombo, Sempronio |
| Team 3 | Dupont, Pierre |
| Team 4 | Durand, Jacques |
| Team 5 | Evans, Harry |
| Team 6 | Fabbro, Caio |
| Team 7 | Férnandez, Fulano |
| Team 8 | Lopes Marques, Pedro |

#### Example 1: 3-round Swiss points progression

Swiss points used in this example:

* Win: 3 points
* Draw: 1 point
* Loss: 0 points

Round results:

| Round | Group | Pairing | Result | Points granted |
|-------|-------|---------|--------|----------------|
| 1 | A | Team 1 vs Team 2 | Team 1 wins | Team 1 +3 |
| 1 | A | Team 3 vs Team 4 | Team 4 wins | Team 4 +3 |
| 1 | A | Team 5 vs Team 6 | Team 5 wins | Team 5 +3 |
| 1 | A | Team 7 vs Team 8 | Team 8 wins | Team 8 +3 |
| | | | | |
| 2 | A | Team 4 vs Team 1 | Team 4 wins | Team 4 +3 |
| 2 | A | Team 5 vs Team 8 | Draw | Team 5 +1, Team 8 +1 |
| | | | | |
| 2 | B | Team 2 vs Team 3 | Team 2 wins | Team 2 +3 |
| 2 | B | Team 7 vs Team 6 | Team 7 wins | Team 7 +3 |
| | | | | |
| 3 | A | Team 4 vs Team 8 | Draw | Team 4 +1, Team 8 +1 |
| | | | | |
| 3 | B | Team 5 vs Team 1 | Team 5 wins | Team 5 +3 |
| 3 | B | Team 2 vs Team 7 | Team 2 wins | Team 2 +3 |
| | | | | |
| 3 | C | Team 3 vs Team 6 | Team 3 wins | Team 3 +3 |

Final Swiss points after round 3:

| Team | Competitor | Swiss points |
|------|------------|--------------|
| Team 4 | Durand, Jacques | 7 |
| Team 5 | Evans, Harry | 7 |
| Team 2 | Colombo, Sempronio | 6 |
| Team 8 | Lopes Marques, Pedro | 5 |
| Team 1 | Bernard, Paul | 3 |
| Team 3 | Dupont, Pierre | 3 |
| Team 7 | Férnandez, Fulano | 3 |
| Team 6 | Fabbro, Caio | 0 |

#### Example 2: 11-team Swiss with byes

This example illustrates how byes are resolved when the tournament has an odd number of teams.
In this case, there are 11 single-person teams.

| Team | Competitor |
|------|------------|
| Team 1 | Bernard, Paul |
| Team 2 | Colombo, Sempronio |
| Team 3 | Dupont, Pierre |
| Team 4 | Durand, Jacques |
| Team 5 | Evans, Harry |
| Team 6 | Fabbro, Caio |
| Team 7 | Férnandez, Fulano |
| Team 8 | Lopes Marques, Pedro |
| Team 9 | Martin, Tizio |
| Team 10 | Navarro, Mengano |
| Team 11 | Ortega, Zutano |

In this Swiss tournament setup:

* A bye is assigned each round when the number of teams is odd.
* The system assigns the bye to the lowest-ranked team that has not received a bye yet.
* If all eligible low-ranked teams already received one, the lowest-ranked team receives it again.
* A bye is scored as a win: +3 Swiss points.
* For ranking purposes, the bye is also counted as one won fight and one fight done.

Bye distribution example across three rounds:

| Round | Bye team | Reason (as implemented) | Bye score effect |
|-------|----------|-------------------------|------------------|
| 1 | Team 11 | Lowest-ranked team at round start, no previous bye | +3 points |
| 2 | Team 10 | Lowest-ranked team in current ordering without previous bye | +3 points |
| 3 | Team 9 | Lowest-ranked team in current ordering without previous bye | +3 points |

A practical consequence is that byes are spread across different teams whenever possible, instead of repeatedly
benefiting the same participant.

Complete 3-round flow example (including byes):

| Round | Group | Pairing | Result | Points granted |
|-------|-------|---------|--------|----------------|
| 1 | A | Team 1 vs Team 2 | Team 1 wins | Team 1 +3 |
| 1 | A | Team 3 vs Team 4 | Team 4 wins | Team 4 +3 |
| 1 | A | Team 5 vs Team 6 | Team 5 wins | Team 5 +3 |
| 1 | A | Team 7 vs Team 8 | Team 8 wins | Team 8 +3 |
| 1 | A | Team 9 vs Team 10 | Team 10 wins | Team 10 +3 |
| 1 | A | Team 11 | Bye | Team 11 +3 |
| | | | | |
| 2 | A | Team 11 vs Team 8 | Draw | Team 11 +1, Team 8 +1 |
| 2 | A | Team 5 vs Team 4 | Team 4 wins | Team 4 +3 |
| 2 | A | Team 10 | Bye | Team 10 +3 |
| | | | | |
| 2 | B | Team 1 vs Team 2 | Team 2 wins | Team 2 +3 |
| 2 | B | Team 3 vs Team 6 | Team 3 wins | Team 3 +3 |
| 2 | B | Team 7 vs Team 9 | Team 7 wins | Team 7 +3 |
| | | | | |
| 3 | A | Team 10 vs Team 4 | Draw | Team 10 +1, Team 4 +1 |
| 3 | A | Team 11 vs Team 8 | Team 11 wins | Team 11 +3 |
| | | | | |
| 3 | B | Team 2 vs Team 3 | Draw | Team 2 +1, Team 3 +1 |
| 3 | B | Team 1 vs Team 7 | Team 7 wins | Team 7 +3 |
| | | | | |
| 3 | C | Team 5 vs Team 6 | Team 5 wins | Team 5 +3 |
| 3 | C | Team 9 | Bye | Team 9 +3 |

Swiss points after round 3:

| Team | Competitor | Swiss points |
|------|------------|--------------|
| Team 4 | Durand, Jacques | 7 |
| Team 10 | Navarro, Mengano | 7 |
| Team 11 | Ortega, Zutano | 7 |
| Team 5 | Evans, Harry | 6 |
| Team 7 | Férnandez, Fulano | 6 |
| Team 2 | Colombo, Sempronio | 4 |
| Team 3 | Dupont, Pierre | 4 |
| Team 8 | Lopes Marques, Pedro | 4 |
| Team 1 | Bernard, Paul | 3 |
| Team 9 | Martin, Tizio | 3 |
| Team 6 | Fabbro, Caio | 0 |

This sequence shows how byes are integrated in both pairing and scoring logic while maintaining Swiss progression
across rounds.

#### Example 3: tie-break impact on teams with equal Swiss points

In this scenario, Team 4 and Team 5 are tied with 7 Swiss points.
Depending on the selected tie-break system, their final order may change.

| Team | Competitor | Swiss points | Buchholz | Median Buchholz | Sonneborn-Berger | Direct Encounter | Point Differential |
|------|------------|--------------|----------|------------------|------------------|------------------|-------------------|
| Team 4 | Durand, Jacques | 7 | 11 | 8 | 8.5 | 0 | +4 |
| Team 5 | Evans, Harry | 7 | 8 | 7 | 7.0 | 0 | +6 |

Resulting order in this example:

* With `Buchholz`, `Median Buchholz`, or `Sonneborn-Berger`: Team 4 ranks above Team 5.
* With `Direct Encounter`: no change in this case, because there is no decisive head-to-head result.
* With `Point Differential`: Team 5 ranks above Team 4.

#### Example 4: different outcomes between Buchholz, Median Buchholz, and Sonneborn-Berger

The following case shows three teams tied on Swiss points, where each tie-break system produces a different order.

| Team | Competitor | Swiss points | Buchholz | Median Buchholz | Sonneborn-Berger |
|------|------------|--------------|----------|------------------|------------------|
| Team 1 | Bernard, Paul | 6 | 18 | 11 | 8.0 |
| Team 2 | Colombo, Sempronio | 6 | 17 | 12 | 9.5 |
| Team 8 | Lopes Marques, Pedro | 6 | 16 | 10 | 10.0 |

Resulting order for this scenario:

* With Buchholz: Team 1, Team 2, Team 8.
* With Median Buchholz: Team 2, Team 1, Team 8.
* With Sonneborn-Berger: Team 8, Team 2, Team 1.

Interpretation:

* Buchholz rewards the strongest overall opponent set.
* Median Buchholz reduces the effect of extreme opponent scores.
* Sonneborn-Berger gives more weight to wins against stronger opponents and can therefore invert the order.

This is why selecting the tie-break rule should be considered part of the tournament definition and communicated to
participants before the first round starts.

## Custom options

Please note that no alternative options are provided for this particular tournament format.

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

If we set a score of 1 point by won match, and one point by draw fight (These values do not make so much sense in a real
tournament,
and are only set for the purpose of this example).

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

To customize these images, access the tournament settings and click on the `Images` button that is inside the edition
window from a tournament.
Choose the specific option you wish to modify.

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
	<img src="./images/RoleAssignation.gif" width="800" alt="Role assignation"> 
</p>

You can also filter by name, last name, or club to locate a specific participant.

Roles such as Referee, Press, Volunteer, and Organizer are solely used when creating tournament lists and
[accreditations](./Support-Sheets#Accreditations);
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
	<img src="./images/TeamCreation.gif" width="800" alt="Team generation"> 
</p>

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
CSV files are plain text documents that store tabular data, where the fields (values) within each record are separated
by commas,
and each record is placed on a separate line.

The first line of the file must specify the fields to be inserted along with their order.
For team insertion, the header should be:
`#name;tournament;member1;member2;member3;member4;member5;member6;member7;member8;member9`.
This header line is mandatory and must be included in the document.

> **Note:** Teams that are not properly formed will be disregarded.
> A team may have fewer members than the maximum allowed by the tournament, but it cannot exceed the maximum number of
> members.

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

Since version 2.19.0, there is a dedicated option available for uploading CSV files when adding new teams.

<img align="middle" src="./images/CSV-Teams.png" width="797" alt="Creating a club"> 

Upon selecting this option, the system will search for files with the '.csv' extension.
Therefore, please ensure that your file has the correct extension before proceeding.

> **Tip:** You can create Excel spreadsheets with the appropriate columns and customize them with your corporate
> identity.
> These spreadsheets can be shared with any club participating in your tournament.
