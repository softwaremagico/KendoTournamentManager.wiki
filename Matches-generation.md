The process of generating matches for a tournament varies depending on the tournament type chosen.
However, the underlying concept remains consistent: teams are selected in a certain order, and an algorithm is applied
to create the necessary matches for the tournament.

# Championship (Senshuken)

Championship tournaments differ slightly from other formats.
Notably, the fight generation button is replaced by a new one representing tournament brackets.
These brackets depict the championship's tree structure organized into levels from left to right.

Only the initial phase is editable, where teams are added to define each pool or group located on the left side of the
screen.
Subsequent phases automatically populate with winners from prior rounds as standard practice in such tournaments.

When calculating tournament progressions (indicated by arrows in the display), the system will endeavor to adhere to the following rules:

- Each pool (except the first and second column) must always have exactly one incoming arrow.
- No pool may have more than two incoming arrows.
- Two first-place winners’ arrows cannot be assigned to the same pool if more than one winner is selected. 
- Whenever possible, first-place winners should remain in the same shiaijo (competition area).
- A bye may only be assigned to a second-place winner (dashed arrow) if all first-place winners are already on a bye; first-place winners always take precedence
  for a bye.
- Teams that have competed against each other in the first round should, as much as possible, avoid facing each other again until the conclusion of the
  tournament.

Please note that arrows are generated prior to team assignment; therefore,
it is the user’s responsibility to ensure appropriate balance within each pool as necessary.

To populate a pool, simply drag and drop a team into it.
The order of the teams within the group is significant, much like in a league setting.
Each group essentially functions as a miniature league where the winning team progresses to the next stage.
If you are indifferent to the order, feel free to utilize the `random` button.

<p align="center">
	<img src="./images/TournamentGroups.gif" width="1200" alt="Assigning championship pools"> 
</p>

> 🎬 **GIF walkthrough:** Select the championship, open **Matches** and then **Pools**. Click **Sorted** to place the available teams in the initial pool.

Once groups are populated, you can create matchups by clicking on the `wizard` button.
Remember that each group will establish a basic league structure.

<p align="center">
	<img src="./images/TournamentMatches.gif" width="1200" alt="Generating championship matches"> 
</p>

> 🎬 **GIF walkthrough:** In the populated pools view, click **Wizard** and confirm the warning. The generated matches appear in the matches view; use **Going back** to return to the tournaments list.

When `Generate the maximum number of matches` is enabled, each pool uses a full round-robin.
If it is disabled, each team participates in at most two matches:
For instance, if there are three teams in the first pool, each team plays two matches;
while in the second pool with only two teams, one match suffices.

To choose the format for each group, select **Championship** in
the main tournament form and check the `Generate the maximum number of matches` option. The field appears with the
tournament's other properties when that type is selected; it can also be changed by editing the tournament.
For example, with 15 competitors participating individually in a tournament, you can expand to a larger tournament
bracket.

In an instance where there are four teams in the first pool and `maximize` option is enabled, six matches will be
generated.
Conversely, in the second pool with only three teams present, three matches will be created.

## Advancing on the championship.

Once all initial level matches conclude, the system will automatically set up subsequent level matchups based on pool
winners.
This process is automated but ensures that all fights have been completed before proceeding further:

<p align="center">
	<img src="./images/AdvancingOnTheTournament.gif" width="1200" alt="Advancing in the championship"> 
</p>

> 🎬 **GIF walkthrough:** In the last pending duel of the initial pools, record **Men** and **Kote**, select the duel and click **Finish Match**. Review and close the pool ranking; the next phase appears with the two pool winners.

The updates made are reflected in the tournament bracket.

<p align="center">
	<img src="./images/TournamentTree.gif" width="1200" alt="Championship bracket after advancing"> 
</p>

> 🎬 **GIF walkthrough:** After the next phase appears in the matches view, click **Pools** to open the championship bracket and see the pool winners in their new positions.

## Changing the number of winners that passes the first level

For your convenience, you have the option to specify that two teams will advance as winners from the initial group
stage.
You can do this by selecting either of the following options:

**One winner:** Only the top-ranked team will progress to the next round.
<img align="left" width="34" height="24" src="./icons/one-winner.svg">

**Two winners:** Both the first and second ranked teams will advance to the next stage.
<img align="left" width="34" height="24" src="./icons/two-winners.svg">

In the illustration below, you can observe a demonstration of switching between one and two winners:

<p align="center">
	<img src="./images/TwoWinners.gif" width="1200" alt="Changing the number of winners"> 
</p>

> 🎬 **GIF walkthrough:** In the pools view, click **Number of winners** to switch from one qualifier to two and observe the additional dashed arrow. Click it again to return to one qualifier.

As illustrated earlier, the structure of the pools adjusts based on whether one or two winners are chosen.
The number of winners selected is indicated directly on the button icon,
with the second winner being transferred to the connected group via a dashed arrow.

# League

In a league setup, each team competes against all others.
This results in a total of `t*(t-1)/2` matches being generated, where `t` represents the number of teams.
An efficient way to speed up the league is by having all teams (except the first) engage in two consecutive matches.

To determine the team order, you have options available.
You can drag and drop teams from left to right within the window or choose between two distinct methods: `sorted`
and `random`.

<p align="center">
	<img src="./images/MatchGeneration.gif" width="1200" alt="Match generation"> 
</p>

> 🎬 **GIF walkthrough:** Select the league, open **Matches**, click **Wizard** and confirm the warning. In the generator, click **Sorted** to place the teams in order, then **Accept** to generate the matches.

### Sorted order

Opting for alphabetical order entails selecting the `sorted` option in the generation window, which adds teams according
to their name's order.
This method ensures consistency in team placement regardless of how many times you click on the button.

<p align="center">
	<img src="./images/LeagueFIFO.gif" width="1200" alt="Sorted team order"> 
</p>

> 🎬 **GIF walkthrough:** In the match generator, click **Sorted** to place all available teams in alphabetical order.

### Random order

Alternatively, if you prefer a random arrangement of teams, you can choose the `random` option in the window.
Each click randomly arranges the teams; the same order may occur more than once.

<p align="center">
	<img src="./images/LeagueRandom.gif" width="1200" alt="Random team order"> 
</p>

> 🎬 **GIF walkthrough:** In the match generator, click **Random** to arrange the available teams and click it again to reshuffle them.

## Changing the first team that remains in the shiaijo

As you can see on the previous example, the order of the fights usually is:

```
Team1 - Team2
Team3 - Team2
Team3 - Team4
...
```

In some cases, clubs may desire a specific sequence for their matches.
In such instances, disabling the switch during team generation will result in a custom order as illustrated below:

```
Team1 - Team2
Team1 - Team3
Team4 - Team3
...
```

Here is an example execution showcasing how these processes unfold:

<p align="center">
	<img src="./images/LeagueLIFO.gif" width="1200" alt="Changing the league match order"> 
</p>

> 🎬 **GIF walkthrough:** Edit the league and turn off **First team will be the first out when generating the next match**, then save. Open **Matches**, run the **Wizard**, sort the teams and accept to generate the match order.

### Reverse order

This button, as its name suggests, reverses the current ranking of the teams.
For instance, if the ranking button organizes the teams from those with higher skills to those with lower skills,
using this button will rearrange them to display from the team with lower abilities to the one with higher abilities.
This button will only be effective if teams have already been selected.

# Swiss System

Swiss generation follows a round-based flow:

1. Create the first round pairings from the currently registered teams.
2. Complete all matches in that round.
3. Generate the next round, where teams are paired by accumulated match points.
4. Repeat until the configured number of rounds is reached.

In each round, teams are ordered by Swiss points and then by team name, and teams with similar scores are paired first.
If the number of teams is odd, one team receives a bye.
Byes are assigned starting from the end of that pairing order, avoiding a repeat recipient when possible.

By default, repeated pairings are prevented.
If this rule is enabled and no valid full pairing can be produced, the system automatically allows repeated pairings
for that round to ensure progress.

The final ranking is based on the configured Swiss points (normally win = 3, draw = 1), and ties are resolved using
the tie-break rule selected in the Swiss properties of the main tournament form. Check the scoring values before
generating the first round; see [Swiss options](./Tournament-Swiss#options).

# Kachinuki

In kachinuki mode, you have the flexibility to choose the sequence in which teams will compete.
Traditionally, teams are arranged from least to most experienced members, but this can be customized according to your
preference.

> **Tip:** utilize the `wizard` button which automatically organizes teams based on their statistics.
> This feature arranges teams from those with lower statistics to those with better statistics.

Once you establish the order, only one match will be initiated initially.
Subsequent matches will depend on the outcome of the preceding one.
Matches will continue indefinitely, repeating the team order if necessary.
Feel free to pause at any point and review competitors' rankings for current scores.

<p align="center">
	<img src="./images/Kachinuki.gif" width="1200" alt="Kachinuki match generation"> 
</p>

> 🎬 **GIF walkthrough:** With the Kachinuki tournament selected, open **Matches**, click **Wizard** and confirm the warning. In the generator, click **Wizard** to order the teams, then **Accept** to create the first match.

### Draw resolution

You have the option to modify how drawn matches are handled when setting up the order.
By default, if there is no clear winner in a match, both teams are disqualified.
However, you can adjust this setting so that either the *king* must win to stay in contention or vice versa.

# Senbatsu

Utilize the `wizard` to establish the ladder structure.
The system will rank competitors based on their performance from the previous year,
placing those with lower ranks at the bottom of the ladder.
Once the ranking is established, press the '+' button to initiate a new challenge each time the prior one concludes.
The user experience will provide guidance according to the selected 'challenge distance.'

In this example, we present a Senbatsu tournament with rankings arranged from lowest to highest. :

```
"M. López", "Fabbro, C.", "Beranard, P.", "Colombo, S.", "Durand, J.", "Radríguez, Z." and "Fernández, F."
```

<p align="center">
	<img src="./images/SenbatsuOrder.png" width="800" alt="Senbatsu Order Generation"> 
</p>

The subsequent image illustrates the standard process for generating challenges.
In this scenario, the red team remains unchanged as it always consists of the lowest-ranked team that has not been
disqualified;
in this case, it is represented by "M. López." He has the option to challenge any of the following opponents:
"Fabbro, C." (not shown in the image), "Beranard, P.," and "Colombo, S." However, "Durand, J." and others cannot be
challenged due to exceeding the permissible challenge distance for this tournament.

<p align="center">
	<img src="./images/SenbatsuFightGeneration.png" width="800" alt="Senbatsu Match Generation"> 
</p>

# Dethrone the King Tournament

Exhibits a behavior akin to Kachinuki.

> **Tip:** To organize teams according to their statistics, click the `wizard` button.
> You can either maintain the default setting, which arranges the teams in descending order based on their skills,
> or select the reverse option to switch to ascending order.

### Draw resolution

When a draw occurs, you have the option to disqualify either the last team that entered the shiaijo or the first one.
However, unlike the Kachinuki option, there must always be a declared winner.

# Loop

In a loop tournament, each competitor faces all others without breaks.
More demanding than kachinuki mode, this format aims to enhance competitors' endurance and energy conservation skills.
In this case, matchups typically begin with the most experienced competitor and proceed towards less experienced ones,
especially if avoiding `repeated matches option` is preferred.

<p align="center">
	<img src="./images/Loop.gif" width="1200" alt="Loop match generation"> 
</p>

> 🎬 **GIF walkthrough:** With the loop tournament selected, open **Matches**, click **Wizard** and confirm the warning. In the generator, click **Wizard** to order the teams, then **Accept** to generate the matches.

> **Tip:** To sort teams based on their statistics, use the `wizard` button.
> This feature arranges teams in descending order, starting with those boasting superior statistics and moving down to
> those with lower performance metrics.

In a loop tournament, the number of matches is twice that of a regular league: t*(t-1).

### Avoiding repeated matches

Enabling this option ensures each team faces every other team only once.
Consequently, the first team entering the shiaijo will play more consecutive matches compared to the last team,
which won't have any consecutive games.

<p align="center">
	<img src="./images/LoopLimited.gif" width="1200" alt="Loop without repeated matches"> 
</p>

> 🎬 **GIF walkthrough:** Select the loop tournament and click **Edit**. Enable **Avoid duplicated matches** and save. Open **Matches**, run the **Wizard**, confirm regeneration, order the teams with **Wizard** and click **Accept**.

With this setting activated, the total number of matches aligns with a league format: (t*(t-1))/2.
The alteration lies solely in how teams are distributed.

# Custom Tournament

A custom tournament allows for manual addition of matches without any automated algorithm involved in generating
fixtures.
This feature is beneficial if you wish to create a tournament that isn't predefined in this software.

<p align="center">
	<img src="./images/Custom.gif" width="1200" alt="Creating a custom match"> 
</p>

> 🎬 **GIF walkthrough:** With the custom tournament selected, open **Matches** and click **Add**. Drag one team into each of the red and white positions, then click **Add** to create the match.

No specific settings are associated with this type of tournament.
