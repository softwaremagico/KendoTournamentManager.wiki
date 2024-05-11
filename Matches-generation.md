Depending on the selected tournament type, the match generation can vary.
But the idea is always the same: select some team order, and apply an algorithm that will generate the matches needed
for the tournament.

# League

In a league, all teams fight against the others.
That means that $t*(t-1)/2 fights will be generated, where 't' is the number of fights.
The idea is that all teams (except the first) perform two consecutive matches to speed up the league.

For generating the team order, you can drag and drop the teams from left to the right side of the window,
or use two different options: `sorted`and `random`.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/MatchGeneration.gif" width="800" alt="Match generation"> 
</p>

### Sorted order

You can choose to do alphabetical order by the teams.
Select the `sorted` option on the generation window and all teams will be added respecting the order.
This options uses the team name to generate an order, and always the order will be the same despite how many times you
click on the button.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/LeagueFIFO.gif" width="800" alt="Match generation"> 
</p>

### Random order

If you prefer, you can also choose a random order for the teams.
Select the `random` option on the window, and different team order will be generated.
Each time you click on the button, a new order will be generated.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/LeagueRandom.gif" width="800" alt="Match generation"> 
</p>

## Changing the first team that remains in the shiaijo

As you can see on the previous example, the order of the fights usually is:

```
Team1 - Team2
Team3 - Team3
Team3 - Team4
...
```

Some clubs prefer a different order.
If it is the case, disable the switch when generating the teams, and the generated order will be:

```
Team1 - Team2
Team1 - Team3
Team4 - Team3
...
```

Here you can see an example of execution:

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/LeagueLIFO.gif" width="800" alt="Match generation"> 
</p>

# Kachinuki

On kachinuki mode, you need to select the order of the teams that will fight.
Traditionally, the order is from the less experienced competitor to the most experienced competitor, but you can do in
the way that you want.

> **Tip:** You can use the `wizard` button and will set the teams in ascending order depending on the statistics from the
members of the team.
From teams with worse statistics to teams with better statistics.

When you define the order, only one match will be generated, as the next ones will depend on the result from the
previous one.
Finish the match and the next one will appear.
Matches will be generated forever, repeating the order of the teams if needed.
Feel free to stop at any time and look at the competitor's ranking to see the current score.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/Kachinuki.gif" width="800" alt="Match generation"> 
</p>

### Draw resolution

Remember that you can change the consequences of a draw match with the setting that is available when generating the
order.
By default, if a match has no winner, both teams are disqualified. But you can change the behaviour and define
that the *king* must win to remain on the shiaijo, or the opposite, the *king* must lose to be disqualified.

# Loop

A loop tournament is when one competitor fights against all the other competitors without resting. More exhausting than
kachinuki, the idea is to improve the endurance of the competitor and his ability to save energy.
Here the order is from the more experienced competitor to the less experienced competitor, specially if
avoiding `repeated matches option` is enabled.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/Loop.gif" width="800" alt="Match generation"> 
</p>

> **Tip:** You can use the `wizard` button and will set the teams in descending order depending on the statistics from the
members of the team. 
From teams with better statistics to teams with worse statistics.

The number of matches is double compared to a league: $(t*(t-1)).

### Avoiding repeated matches

If this option is enabled, a team will only fight against another team one time.
That means that the first team to enter into the shiaijo is the one that will perform more consecutive matches, and the
last one will not perform any consecutive match.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/LoopLimited.gif" width="800" alt="Match generation"> 
</p>

With this option enabled, the number of matches is the same as a league: $(t*(t-1))/4.
Only the distribution of the teams is changed.

# Championship

Championship tournaments are slightly different from other tournament types.
The first thing you will notice is that the button for generating fights has disappeared, and instead of this, a new
button has appeared.
The new button represents the tournament brackets and opens a new view where you can define them.

These tournament brackets represent the tree structure of the championship, and are separated by levels (from left to
right).
Only the first level is editable, and is where you can add the teams to define each pool -or group-.
The first level is composed by the pools that are at the left of the screen.
The next levels will be automatically populated by the winners from the previous levels, as is expected in this kind of
tournament.

For populating a pool, drag and drop a team.
The order of the team in the group is important, as is similar than the order on a league.
In fact, each group will be a small league where the team that wins will pass to the next level.
If the order is not important for you, you can use the `random` button.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/TournamentGroups.gif" width="800" alt="Match generation"> 
</p>

After populating the groups, you can generate the fights by pressing the `wizard` button.
Remember that each group will generate a simple league.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/TournamentMatches.gif" width="800" alt="Match generation"> 
</p>

In this case, the property `Generating the maximum number of matches` is disabled by default.
That means that each team will only have a maximum of two matches.
In the previous example, the first pool has three teams, where each team will perform two matches.
In the second pool, as only two teams are available, one match is enough.

If you want to change the behavior and perform a complete league by group (all versus all), you can change the option in
the tournament edition window.
For example, if we generate a tournament with individual teams with our 15 competitors, we can have a bigger tournament
tree.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/TournamentMaximumFights.gif" width="800" alt="Match generation"> 
</p>

In the previous example, the first pool has four teams.
That now generates six matches as the 'maximize' options is enabled.
The second pool that only has three teams generates only three matches.

## Advancing on the championship.

When all fights from the first level are finished, the system will generate the next level matches based on the winners
of the pools.
This is an automated action, only be sure that all fights are finished:

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/AdvancingOnTheTournament.gif" width="800" alt="Match generation"> 
</p>

These changes are also represented on the tournament tree.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/TournamentTree.gif" width="800" alt="Match generation"> 
</p>

## Changing the number of winners that passes the first level

If you prefer, you can define that two teams are selected as the winners from the first level groups.
Press the corresponding button, and you can alternate between:

**One winner** Only the first team from the ranking will pass to the next level.
<img align="left" width="34" height="24" src="https://github.com/softwaremagico/KendoTournamentManager/wiki/icons/oneWinner.png">

**Two winners** The first and the second team from the rankin will pass to the next level.
<img align="left" width="34" height="24" src="https://github.com/softwaremagico/KendoTournamentManager/wiki/icons/twoWinners.png">

On the next image you can see an example switching between one and two winners:

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/TwoWinners.gif" width="800" alt="Match generation"> 
</p>

As you can see in the previous image, the tree structure changes depending on if one or two winners are selected.
The number of winners selected is shown directly in the icon of the button, and the second winner will be moved into the
group connected by the dashed arrow.

# Custom Tournament

A custom tournament is a tournament where you only can add matches manually. No algorithm is involved in the tournament
generation.
This option is useful if you want to create any tournament not represented on this software.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/Custom.gif" width="800" alt="Match generation"> 
</p>

No special settings are related to this type of tournament.
