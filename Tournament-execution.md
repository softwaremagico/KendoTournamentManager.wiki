## Matches view icons

The toolbar depends on the tournament type, permissions, selection and whether the tournament is locked.
Some actions also require matches to have been generated.

| Icon | Action |
|---|---|
| <img src="./icons/arrow_back.svg" width="24" alt="Back"> | Return to the tournaments table. |
| <img src="./icons/wand.svg" width="24" alt="Wizard"> | Generate or regenerate matches; regeneration requires confirmation and replaces existing matches. See [match generation](./Matches-generation). |
| <img src="./icons/plus.svg" width="24" alt="Add"> / <img src="./icons/minus.svg" width="24" alt="Delete"> | Add a match or delete the selected match, when supported by the tournament type. |
| <img src="./icons/brackets.svg" width="24" alt="Groups"> | Open the groups and bracket manager. See [correcting championship groups](#correcting-groups-in-the-championship-tree). |
| <img src="./icons/check.svg" width="24" alt="Finish"> / <img src="./icons/uncheck.svg" width="24" alt="Reopen"> | Finish the selected duel or reopen a finished duel. See [scores](#scores). |
| <img src="./icons/timer.svg" width="24" alt="Timer"> / <img src="./icons/timer_off.svg" width="24" alt="Hide timer"> | Show or hide the [timer](#timer) for the selected duel. |
| <img src="./icons/whistle.svg" width="24" alt="Whistle"> | Play the whistle while the button is held. |
| <img src="./icons/exchange.svg" width="24" alt="Swap colors"> | Swap the displayed colors. See [colors and team position](#colors-and-team-position). |
| <img src="./icons/exchange-team.svg" width="24" alt="Swap teams"> | Swap the displayed team positions. See [colors and team position](#colors-and-team-position). |
| <img src="./icons/member-order.svg" width="24" alt="Member order"> / <img src="./icons/member-order-disable.svg" width="24" alt="Disable member order"> | Enable or disable [changing team members' order](#change-team-members-order). |
| <img src="./icons/teams-classification.svg" width="24" alt="Team ranking"> | Show the team ranking, when supported by the tournament. See [ranking PDFs](./Support-PDF-Files#ranking). |
| <img src="./icons/competitors-classification.svg" width="24" alt="Competitor ranking"> | Show the tournament's competitors ranking. See [competitors ranking](./Support-PDF-Files#competitors-ranking). |
| <img src="./icons/download.svg" width="24" alt="Download"> | Download the matches list as a PDF. See [matches sheets](./Support-PDF-Files#matches-sheets). |
| <img src="./icons/projector.svg" width="24" alt="Projector mode"> | Open projector mode for displaying matches. |

# Colors and team position

This software is designed to position you in front of the main referee by default.
In this setup, the red team will be on your left, and the white team on your right.
However, there are instances where a different angle at the shiaijo might be required.
The software offers customization options to adjust the view and switch team and/or color positions.

**Swap colors** This feature enables you to switch between red and white colors.
<img align="left" width="24" height="24" style="display: block; margin-right: 20px;" src="./icons/exchange.svg">

<p align="center">
	<img src="./images/SwappingColors.gif" width="1200" alt="Swapping colors"> 
</p>

> 🎬 **GIF walkthrough:** In the matches view, click **Inverse Colours** to swap the displayed colors, then click it again to restore them.

**Swap teams** You can use this function to reverse the positions of the teams from left to right.
<img align="left" width="24" height="24" style="display: block; margin-right: 20px" src="./icons/exchange-team.svg">

Feel free to experiment with both buttons until you find a visual layout that suits you best.
It's important to note that these changes are purely visual and do not impact any stored data.

<p align="center">
	<img src="./images/SwappingElements.gif" width="1200" alt="Swapping teams"> 
</p>

> 🎬 **GIF walkthrough:** Click **Inverse Teams** to exchange the teams' positions on screen, then click it again to restore them.

### Change team members order

Another customization option allows you to alter the order of team members during the tournament.
While this feature is not standard and should not be used in official tournaments, it can be beneficial for training
events within your club.

**Swap members** With this function, you can rearrange the order of team members.
<img align="left" width="24" height="24" style="display: block; margin-right: 20px;" src="./icons/member-order.svg">

Using this feature will affect member order for all upcoming matches but will not retroactively change completed
matches.

<p align="center">
	<img src="./images/SwappingMembers.gif" width="1200" alt="Swapping Members"> 
</p>

> 🎬 **GIF walkthrough:** In the matches view, enable **Change the order of a team**, drag Mika's handle to Yuki's position and disable the mode. Their positions in the upcoming duels are exchanged.

#### Substitutes

When you choose a team size larger than the match size specified in the [tournament generation](./Tournament-definition#how-to-define-a-tournament), 
some team members will not participate in the matches. 
These members are referred to as substitutes. 
By using the option to change the order of team members, you can also select a member from the substitutes.

For example, consider a tournament where the `match size` is three and the `team size` is five:

<p align="center">
	<img src="./images/Substitutes.gif" width="1200" alt="Substitutes"> 
</p>

> 🎬 **GIF walkthrough:** In a tournament with five members per team and three active positions, enable **Change the order of a team** to reveal the substitutes. Drag a substitute into an active position, then disable the mode.

In the image above, notice that the last two members of each team have a different background color and do not have scoring options. 
These substitutes are initially hidden but become visible when you press the button to change the order of team members, 
allowing them to be swapped into active positions.

# Scores

Once all matches are set up and the tournament commences, it's essential to keep track of all scores.
Adding a score is straightforward: simply select the appropriate spot with your mouse (or touchscreen) and choose the
score from a menu.

To add faults, locate a small rectangle near the score.
Clicking on it will bring up a menu where you can add a fault.
When two faults are added, a hansoku point will be automatically assigned to the opposing competitor.

<p align="center">
	<img src="./images/Scores.gif" width="1200" alt="Scores"> 
</p>

> 🎬 **GIF walkthrough:** Click a score box for Hana and choose **Men**. Click her other score box and choose **Kote**; both points appear on the scoreboard.

> **Tip:** You can input scores from outside to inside or from center to outside; both methods are equally effective.
> The first method is considered standard and recommended by the European Kendo Federation, while the second method is
> demonstrated in various examples.
> Be careful, as if you choose the second method, the system will set automatic hansokus to the outer position if no other score is set yet.

### Missing opponent (fusen-gachi)

If a generated duel has a competitor on only one side, selecting and finishing that duel assigns two
**fusen-gachi** scores to the present competitor. For example, in a team match with an unfilled position on the
white side, finish that position's duel to record the walkover for the red competitor.
Reopening the duel clears the automatically assigned fusen-gachi scores. Verify team composition and the event's
rules before recording the result; substitutes can be brought into active positions as described above.

# Advancing on the matches

Once the time expires or one competitor earns two points, the match must conclude.
Click on the `finish` button to end the match and proceed to the next one.

**Finish** Marks the selected match as completed.
<img align="left" width="24" height="24" style="display: block; margin-right: 20px" src="./icons/check.svg">

<p align="center">
	<img src="./images/AdvancingMatches.gif" width="1200" alt="Advancing"> 
</p>

> 🎬 **GIF walkthrough:** Select Hana's duel after recording its scores and click **Finish Match**. The completed duel is marked and the next duel is selected.

> **Tip:** You can also end a match by pressing the `[Enter]` key on your keyboard.

If both competitors have an equal score at the end of the fight, the system will automatically label it with an `X`.

If you accidentally finish a fight but wish to reverse this action, simply click on the `finish` button again to remove
its finished status.

### Filtering

In addition to other software views, there is an option for filtering matches.
Enter any letters, and matches where a competitor's name or last name, team name, or club name matches your filter will
be displayed.

<p align="center">
	<img src="./images/FilteringFights.gif" width="1200" alt="Filtering a match"> 
</p>

> 🎬 **GIF walkthrough:** Enter **Kenji** in the matches filter to show no matches, replace it with **Hana** to find her match, and clear the field to show all matches again.

#### Shiaijo Selection

Please, check [this section](./Multiples-Shiaijos).

# Draw resolution

In certain tournaments, such as leagues or championships, determining a clear winner is essential. This additional fight
is called **daihyōsen**.
When two teams share the same ranking and hold the top position in a league or championship pool, an additional match
must be arranged to determine the ultimate victor.

Once all scheduled matches have concluded and the rankings are displayed, an option to organize extra matches to break
any ties that may exist will be provided.

<p align="center">
	<img src="./images/Undraw.gif" width="1200" alt="Resolving a tie"> 
</p>

> 🎬 **GIF walkthrough:** Finish the last drawn duel and review the tied team ranking. Click **Undraw**, select Mika and Yuki as the teams' representatives, and click **Accept** to create their deciding duel.

Each participating team selects one representative to compete in the deciding match.
The daihyōsen is a single-point contest, where the first competitor to score a point is declared the winner, and there is no time limit imposed.
Sometimes this is also called *Golden Point*.

> **Tip:** It is important to note that these daihyōsen matches do not contribute towards a competitor's statistics
> in the same manner.
> If a competitor wins one or more of these special matches, their ranking will be marked with an asterisk on the board.

In cases where multiple teams are involved in a tie, several matches will need to be generated to resolve the situation.
The system is designed to assist in creating all necessary tie-breaking matches efficiently.

<p align="center">
	<img src="./images/MultiplesUndraw.gif" width="1200" alt="Resolving a tie between multiple teams"> 
</p>

> 🎬 **GIF walkthrough:** Finish the last drawn duel and click **Undraw** in the tied ranking. For each of the three team pairings, select one representative per team, then click **Accept** to create the deciding duels.

For instance, if all teams find themselves in a deadlock situation, a series of matches will be arranged accordingly.
Even after these initial tie-breakers are resolved, should new ties emerge, additional matches will be organized.

# Timer

This software comes equipped with a timer feature for each match.
By selecting the `timer` button, users can access and utilize this function effectively.

**Timer** Use this feature to open or close a timer for each match.
The timer assigned for the selected match will then become visible on screen.
<img align="left" width="24" height="24" style="display: block; margin-right: 20px" src="./icons/timer.svg">

The default match duration will be displayed, but you have the option to adjust the time by adding or subtracting it,
providing additional flexibility.

<p align="center">
	<img src="./images/Timer.gif" width="1200" alt="Timer from a match"> 
</p>

> 🎬 **GIF walkthrough:** Select a duel, click **Show Chronometer**, start the timer, pause it and use **+1′** to add a minute.

> **Tip:** You can open or close the timer by pressing `[t]` key.

The timer changes color as the match nears its end, with digits turning yellow or red to indicate proximity to `00:00`
and alert you to the approaching conclusion.
The time of each match is recorded upon completion, allowing you to revisit any match and view the timer.
Hovering over a score will reveal its corresponding time information.

> **Tip:** You can control the timer by starting/stopping it with the `[Space]` key and finishing the match
> with `[Enter]`.
> Reset the timer by pressing `[Home]` or `[Backspace]`, while closing it can be done using `[Esc]`.

An alarm will sound when a match reaches its designated time limit to notify you.

You have the flexibility to reposition the timer at any point in time.
Simply drag either of the two horizontal bars located at the top of the timer using your mouse or finger to change its
position.


<p align="center">
	<img src="./images/MovingTimer.gif" width="1200" alt="Moving the timer"> 
</p>

> 🎬 **GIF walkthrough:** With the timer open, drag its top handle to reposition it over the matches view.

By utilizing this timer, additional statistics will be generated for competitors as it tracks various data such as match
duration and scoring times.

# Correcting Groups in the Championship Tree

**Restore Groups** This option recalculate teams position on pools.
<img align="left" width="24" height="24" style="display: block; margin-right: 20px" src="./icons/restore.svg">

In the event that scores have been incorrectly entered into the system, resulting in erroneous team assignments for the subsequent phase of the championship,
it is possible to rectify the tree by following these steps:

- Correct any inaccuracies in the scores.
- Remove any matches generated within the incorrect pool.
- Access the bracket designer and select the option to recalculate the composition of teams within the pools.
- Complete the most recent match to proceed with the tournament.

<p align="center">
	<img src="./images/FixingGroupsTeams.gif" width="1200" alt="Correcting group assignments after changing a match result"> 
</p>

> 🎬 **GIF walkthrough:** Select a completed match and reopen it. Clear the original scores and enter the corrected scores for the other competitor. Select and delete the incorrectly generated match in the next phase, then open the pool designer and choose **Correct the structure of groups that do not have any assigned fight**. Return to the matches and finish the corrected match; the new winner advances to the next phase.
