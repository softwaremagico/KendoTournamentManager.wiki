# Colors and team position

This application by default assumes that you will be in front of the main referee.
Then the red team would be on your left, and the white team will be on your right.
But in some cases, this is not possible, and you have a different angle in the shiaijo.
The software allows you to customize the view, and change the team and/or color positions.

**Swap colors** Allows you to exchange the red and white colors.
<img align="left" width="34" height="24" src="https://github.com/softwaremagico/KendoTournamentManager/wiki/icons/swapColors.png">

**Swap teams** Allows you to invert the position of the teams from left to right.
<img align="left" width="34" height="24" src="https://github.com/softwaremagico/KendoTournamentManager/wiki/icons/swapTeams.png">

Play with both buttons until you find a visualization where you feel more comfortable.
These changes are only visual changes and do not affect the internal data stored.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/SwappingElements.gif" width="800" alt="Swapping Elements"> 
</p>

### Change team members order

There is another action to customize your fights that allows you to change a team's member order meanwhile the
tournament is executed.
This option is not standard and must not be used in official tournaments, but can be useful in a training tournament of
your club.

**Swap members** Allows you to change the member order in a team.
<img align="left" width="34" height="24" src="https://github.com/softwaremagico/KendoTournamentManager/wiki/icons/swapMembers.png">

Using this option will change the member's order for all the next matches.
But not for the matches that have already finished.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/SwappingMembers.gif" width="800" alt="Swapping Members"> 
</p>

# Scores

When all matches are ready, and the tournament is started, you need to take notes of all the scores that will be
performed.
Adding a score is as simple as selecting the correct place for a score with your mouse (or finger in a
touchscreen) and selecting from a menu the score.

For adding faults, you have a small rectangle very close to the score.
Clicking on there will pop up a different menu, with the option to add a fault.
If two faults are added, a hansoku point will be automatically added to the opposite competitor.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/Scores.gif" width="800" alt="Scores"> 
</p>

> **Tip:** you can put the scores from outside to inside, or from center to outside.
> There is no difference for the system.
> The first one is the most standard way to do it, and the one suggested by the European Kendo Federation, the second
> one is the one that is shown in several examples here.

# Advancing on the matches

After the time is over or one competitor has performed two points, the match must be finished.
Press the `finish` button to finish the match and automatically select on the next one.

**Finish** Finishes the selected match.
The selected match will be marked as over.
<img align="left" width="34" height="24" src="https://github.com/softwaremagico/KendoTournamentManager/wiki/icons/finishFight.png">

> **Tip:** You can also finish a match pressing the `[Enter]` key from your keyboard.

If two competitors have the same score when the fight is over, the system will automatically mark the match with an 'X'.

If for any reason you have finished a fight, but you want to undo the action, press the `finish` button again and will
remove the finished status.

### Filtering

As other views from the software, you have an option for filtering the matches.
Type any letters and all matches where a competitor matches the filter by name or lastname, or the team name, or the
club name, will be shown.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/Filtering.gif" width="800" alt="Filtering a match"> 
</p>

# Draw resolution

In some tournaments, such as league or championship, a winner is needed.
Therefore, if two teams have the same ranking and are in the first position from a league
or in a group from a championship, an extra fight must be generated to have a clear winner.

When all involved matches are over and the ranking window is shown, an option to generate extra fights to solve any tie
that is present will be available.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/Undraw.gif" width="800" alt="Undraw"> 
</p>

Select a representative from both teams that will fight in an extra fight.
Only one point is needed to solve the draw score;
therefore, the match is represented slightly different from a standard one.

> **Tip:** These extra fights for resolving a tie result, does not count for the statistics from a competitor in the
> same way.
> If a competitor has won one or more of these special fights, an `*` will be present on the ranking.

If for any reason, multiple teams are involved in a draw result, multiple matches must be generated to solve the
situation.
The system will help you to generate all of them.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/MultiplesUndraw.gif" width="800" alt="Multiples Undraw"> 
</p>

On the previous example, all teams are involved in a draw situation.
Then a combination of fights is generated.
Note that after solving these draw fights still a new draw result exists, new fights will be generated.

# Timer

This software has included a timer.
Press the `timer` button to user it.

**Timer** Open or close the timer for a match.
A timer prepared for the selected match will be shown.
<img align="left" width="34" height="24" src="https://github.com/softwaremagico/KendoTournamentManager/wiki/icons/timer.png">

The default duration of match will appear. But you have some controls for adding or subtracting time.
Giving you some extra flexibility.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/Timer.gif" width="800" alt="Timer from a match"> 
</p>

Also, the timer has different colors, depending on the closer the time is to `00:00` the digits will change to yellow or
red, to aware you how close you are for the end of the match.
When finishing a match, the time is also stored with it.
You can go back to any match to see the timer. And putting your mouse over a score will provide the time information for
this score.

> **Tip:** You can start/stop the timer pressing the `[Space]` key from your keyboard. Also, you can use `[Enter]` to
> finish the match. If you press `[Home]` or `[Backspace]` key the timer will be reset. And if you press `[Esc]` key,
> the timer will be closed.

If the time of a match finishes, you will hear an alarm to advise you.

You can change the position of the timer at any moment.
Drag with your mouse or finger the two horizontal bars at the top of the timer to change the position.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/MovingTimer.gif" width="800" alt="Timer from a match"> 
</p>

If you use this timer, some extra statistics will be generated for the competitors, as the system will be aware of the
match duration, scoring time, etc. 
