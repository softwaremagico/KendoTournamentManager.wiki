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

The number of matches is double compared to a league: $(t*(t-1)).

### Avoiding repeated matches

If this option is enabled, a team will only fight against another team one time.
That means that the first team to enter into the shiaijo is the one that will perform more consecutive matches, and the
last one will no perform any consecutive match.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/LoopLimited.gif" width="800" alt="Match generation"> 
</p>

With this option enabled, the number of matches is the same as a league: $(t*(t-1))/4.
Only the distribution of the teams is changed.

# Championship

# Custom

A custom tournament is a tournament where you only can add matches manually. No algorithm is involved in the tournament
generation.
This option is useful if you want to create any tournament that is not represented on this software.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/Custom.gif" width="800" alt="Match generation"> 
</p>

