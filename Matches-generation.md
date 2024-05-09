Depending on the selected tournament type, the match generation can vary. But always the idea is the same: select some team order, and apply an algorithm that will generate the matches needed for the tournament. 

# League

On a league, all teams fights against the others. That means that $t*(t-1)/2 fights will be generated, where 't' is the number of fights. The idea is that all teams (except the first) perform two consecutive matches to speed up the league.  

For generating the teams order, you can drag and drop the teams from left to the right side of the window, or use two different options: `sorted`and `random`. 

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/MatchGeneration.gif" width="800" alt="Match generation"> 
</p>

### Sorted order

You can choose to do alphabetical order by the teams. Select the `sorted` option on the generation window and all teams will be added respecting the order. This options uses the team name to generate an order, and always the order will be same despite how many times you click on the button. 

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/LeagueFIFO.gif" width="800" alt="Match generation"> 
</p>

### Random order

If you prefer, you can also choose a random order for the teams. Select the `random` option on the window, and different team order will be generated. Each time you click on the button, a new order will be generated. 

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/LeagueRandom.gif" width="800" alt="Match generation"> 
</p>

## Changing the first team that remains in the shiaijo

As you can see on the previous example, the order of the fights is usually:

```
Team1 - Team2
Team3 - Team3
Team3 - Team4
...
```
Some clubs prefer a different order. If is the case, disable the switch when generating the teams, and the generated order will be:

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
