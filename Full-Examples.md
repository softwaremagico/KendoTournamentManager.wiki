# League

If your club doesn't have a large number of kendokas, organizing a league tournament may be the most suitable option for
your training sessions.
Assuming that you regularly hold leagues at your dojo and all the necessary data is already in the system.

Your initial step should involve setting up the league with its
specific [rules](./Tournament-definition#Scoring-Rules).
Determine the team size based on the league's duration; note that larger team sizes lead to quicker leagues.

Ensure that all new participants are registered in the system if their data is not already there, and if
needed, [register it](./Adding-participants).
Assign them their roles as outlined in
the [guidelines](./Tournament-definition#assigning-roles).

For a concrete club session, suppose four participants compete individually. Create a **League** tournament with
team size **1**, assign each participant the **Competitor** role and create four one-person teams, named Team 1
through Team 4. Set the duel duration, scoring rules and number of shiaijos to match your session.

Next, proceed with
creating [teams](./Tournament-definition#team-creation).
You can add them manually, randomly, or in a balanced manner, depending on your strategy.
Ultimately, you will have a collection of teams.
Verify
the [time estimation](./Tournament-definition#fights-and-time-estimation)
for your league to ensure it can be completed within the allocated timeframe.
Four teams produce six matches: every team faces each of the other three once. Allow additional time for
announcements, changes between competitors and any tie resolution.

Once the league is nearly set up, it's time to create
the [matches](./Matches-generation#league), and kick off
your
tournament.
In **Matches**, run **Wizard**, confirm the warning, arrange the teams with **Sorted**, **Random** or by dragging
them, and accept. Check that the generated list contains all six different pairings before beginning.
It's advisable to utilize the
integrated [timer](./Tournament-execution#timer) as it
offers more detailed statistics for each participant.

For example, Team 1 could beat Teams 2, 3 and 4; Team 2 could beat Teams 3 and 4; and Team 3 could beat
Team 4. Record the actual scores and finish every duel in the application. In this example Team 1 is the
undefeated winner; consult the configured scoring rules and ranking for the remaining positions.

After all matches have concluded,
the [rankings](./Support-PDF-Files#Ranking) will be
revealed, showcasing the winner or
how [ties](./Tournament-execution#draw-resolution) can be
settled following standard Kendo procedures.

Consider posting the tournament outcomes on
your [website](./Support-PDF-Files#publishing-your-tournaments-results-on-a-webpage).
Over time, your webpage will become a repository of all previous tournaments organized by your club.

Please be reminded that it is possible to furnish each participant with
a [QR code](./Extra-features#Competitor-Access) for the
purpose of monitoring their respective statistics.

# League with a final match

Feel free to explore various tournament formats and rules to suit your preferences.
For instance, you can design a league where teams with the highest scores compete in an additional match to determine
the ultimate tournament winner.

To implement this idea in your championship, but do not create a tournament as a league, but as a championship. Select
the option for generating the [maximum number of matches](./Tournament-Championship)
to simulate a league structure. Now select [two winners](./Matches-generation#changing-the-number-of-winners-that-passes-the-first-level)
for the tournament, and the result must be something like the next picture:

<p align="center">
	<img src="./images/Customized League.png" width="800" alt="Customized League"> 
</p>


As you can see, the league will be performed as usual, but when finished and extra match will be added to include the
desired final match.
Perform it and the results will be reflected in the ranking.

For example, place four one-person teams in a single initial pool, enable **Generate the maximum number of matches**
and select **two winners** in the pools view. Verify the bracket shows both qualifiers progressing before running
the wizard. The initial pool then contains six matches, followed by a final between its two highest-ranked teams.

After recording and finishing all six pool matches, review the pool ranking and resolve any tie as required by
your rules. The two qualifiers should appear in the next phase; finish their final match and review the resulting
ranking. The final can be a rematch of a pool fixture, so explain this format to participants beforehand.

# From Pools to Final: A 15-Team Championship

This example uses 15 individual competitors, each in a one-person team. Eight initial pools lead to
quarterfinals, semifinals and a final. Seven pools contain two teams and one contains a single team, which
advances without an initial match (a *bye*). With one qualifier per pool, the event has 14 matches in total,
excluding any additional tie-resolution duels.

## Prepare the tournament and pools

1. Register any missing [clubs](./Adding-clubs) and [participants](./Adding-participants), and assign the
   competitors their [roles](./Tournament-definition#assigning-roles).
2. Create a **Championship** tournament with team size **1**. Select **International** scoring, and set the duel
   duration and available shiaijos according to the event regulations.
3. Create 15 one-person teams, named Team 1 through Team 15 for this example. Check the
   [time estimate](./Tournament-definition#fights-and-time-estimation), allowing time for changes and tie resolution.
4. Open **Matches → Pools**, create eight initial pools and select **one winner**. Drag the teams into the pools
   as shown below. Check the bracket arrows and shiaijo assignments before running **Wizard** and confirming.

| Initial pool | Teams |
|--------------|-------|
| A | Team 1, Team 2 |
| B | Team 3, Team 4 |
| C | Team 5, Team 6 |
| D | Team 7, Team 8 |
| E | Team 9, Team 10 |
| F | Team 11, Team 12 |
| G | Team 13, Team 14 |
| H | Team 15 |

Each two-team pool produces one match; Team 15 advances from its single-team pool without fighting in the initial
phase. This bye is not a recorded duel or a scored victory against an imaginary opponent. The bracket arrows are
generated before teams are assigned, so check that the distribution is appropriate for your event. The following
crossings use the standard generated bracket with these pools in the given order and one qualifier per pool.

## Run the initial pools

Record each duel's scores and finish it explicitly. Under International scoring, pool rankings compare matches
won first, followed by drawn matches, fights won and hits when needed. Here every team has one competitor and
every played match has a winner, so each pool is decided by its single match. The numbers below are **ippon**,
not Swiss-style match points.

| Pool | Match | Ippon (first–second) | Pool ranking: team (matches won, fights won, hits) |
|------|-------|----------------------|---------------------------------------------------|
| A | Team 1 vs Team 2 | 2 MEN–0 | 1st Team 1 (1, 1, 2); 2nd Team 2 (0, 0, 0) |
| B | Team 3 vs Team 4 | 2 MEN–0 | 1st Team 3 (1, 1, 2); 2nd Team 4 (0, 0, 0) |
| C | Team 5 vs Team 6 | 0–2 MEN | 1st Team 6 (1, 1, 2); 2nd Team 5 (0, 0, 0) |
| D | Team 7 vs Team 8 | 0–2 MEN | 1st Team 8 (1, 1, 2); 2nd Team 7 (0, 0, 0) |
| E | Team 9 vs Team 10 | 2 MEN–0 | 1st Team 9 (1, 1, 2); 2nd Team 10 (0, 0, 0) |
| F | Team 11 vs Team 12 | 2 MEN–0 | 1st Team 11 (1, 1, 2); 2nd Team 12 (0, 0, 0) |
| G | Team 13 vs Team 14 | 2 MEN–0 | 1st Team 13 (1, 1, 2); 2nd Team 14 (0, 0, 0) |
| H | Team 15: bye | No duel | Team 15 advances without a played match |

Review the pool rankings and resolve any ties according to the event rules. Once all initial matches are finished,
the application advances the pool winners to the next phase. Open **Pools** to verify their positions and check
the matches and shiaijos before calling the quarterfinalists.

## Quarterfinals, semifinals and final

With the standard bracket, adjacent pools feed the same quarterfinal, and adjacent quarterfinals feed the same
semifinal. The results below follow the pool winners and scores given in this example. A customized bracket or a
different pool order changes the crossings.

| Phase | Bracket | Match | Ippon (first–second) | Winner's phase record (matches won, fights won, hits) | Advances |
|-------|---------|-------|----------------------|-------------------------------------------------------|----------|
| Quarterfinal | Q1 | Team 1 vs Team 3 | 2 MEN–0 | 1, 1, 2 | Team 1 |
| Quarterfinal | Q2 | Team 6 vs Team 8 | 0–2 MEN | 1, 1, 2 | Team 8 |
| Quarterfinal | Q3 | Team 9 vs Team 11 | 2 MEN–0 | 1, 1, 2 | Team 9 |
| Quarterfinal | Q4 | Team 13 vs Team 15 | 0–2 MEN | 1, 1, 2 | Team 15 |
| Semifinal | Q1 winner vs Q2 winner | Team 1 vs Team 8 | 2 MEN–0 | 1, 1, 2 | Team 1 |
| Semifinal | Q3 winner vs Q4 winner | Team 9 vs Team 15 | 0–2 MEN | 1, 1, 2 | Team 15 |
| Final | Semifinal winners | Team 1 vs Team 15 | 0–2 MEN | 1, 1, 2 | Champion: Team 15 |

Each losing team in these two-team pools has a phase record of **0 matches won, 0 fights won and 0 hits**.
The phase records above reset for each new pool; they are not cumulative tournament totals.

Finish all four quarterfinals, then both semifinals, and check the qualifiers at each phase. Record and finish the final, then
review the final ranking and match sheets. Team 15 is the champion and Team 1 the finalist in this example.
If an elimination match is tied, use the event's published rules and the application's
[draw resolution](./Tournament-execution#draw-resolution) before advancing.

## Check the complete results

The following table sums actual played matches and ippon across all phases of this hypothetical bracket.
It is a verification aid, **not** a substitute for the application's official championship ranking: advancement
and final placement follow the bracket, not simply the total number of wins or hits.

| Teams | Played | Wins | Losses | Ippon scored–received | Last phase |
|-------|--------|------|--------|-----------------------|------------|
| Team 15 | 3 | 3 | 0 | 6–0 | Champion |
| Team 1 | 4 | 3 | 1 | 6–2 | Final |
| Team 8 | 3 | 2 | 1 | 4–2 | Semifinal |
| Team 9 | 3 | 2 | 1 | 4–2 | Semifinal |
| Teams 3, 6, 11 and 13 | 2 each | 1 each | 1 each | 2–2 each | Quarterfinal |
| Teams 2, 4, 5, 7, 10, 12 and 14 | 1 each | 0 each | 1 each | 0–2 each | Initial pool |

For example, Team 15's bye does not add a played match or ippon: its three recorded matches are the quarterfinal
win over Team 13, the semifinal win over Team 9 and the final win over Team 1. Across all teams there are **28 match appearances**,
**14 wins**, **14 losses** and **28 ippon scored**: each of the 14 matches has two participants and ends 2–0.

## Close the event

Download the [match sheets and ranking](./Support-PDF-Files), verify the scores and save the exports. If desired,
prepare diplomas and [publish the results](./Support-PDF-Files#publishing-your-tournaments-results-on-a-webpage).
Lock the tournament only after checking the results, as locking prevents normal score editing and disables new
guest access.

# Big tournament event

This serves as an illustration of our utilization of this application during past occasions.
Please regard this example solely as a reference that may offer you some insights for your event.
Should any components not be necessary on your end, kindly disregard them.

## Before the tournament

In this scenario, we shall presume that you are organizing a significant tournament where various clubs from multiple
cities (or countries) have been extended invitations.
It is assumed that you have promoted the event in some capacity and all interested clubs are familiar with its
regulations.
For instance, individuals are aware of the event's duration and the requisite data to be submitted.

You now have the option to input the tournament details into the system. For this demonstration, let us consider that
this tournament will operate in championship mode.
Include the [rules](./Tournament-definition#Scoring-Rules),
team size, number of shiaijos, etc.
If there exists an attractive poster for the tournament, you
may [attach it](./Support-PDF-Files#Accreditations) as an
image.
Furthermore, if there are any sponsors involved, you can create an image featuring all of them and include it in the
tournament materials as well.
If is the case, also you can prepare
the [diploma structure](./Support-PDF-Files#Diplomas). All
these preparations can already be completed.

Let's suppose that there is a registration process where each invited club provides participant information and team
compositions for the event.
The manner in which this data is collected is at your discretion;
however, for illustrative purposes here, I will assume that clubs simply send all required data via email.
In any case, you have received multiple emails in advance which conclude with a list of clubs containing all members
slated to participate in the upcoming tournament.
Each respective club has already determined the team compositions.

Your subsequent actions should
involve [entering all clubs](./Adding-clubs) into the
system.
If a club is already registered in the system, you may skip this step.
However, it is likely that there are one or more new clubs that need to be added.

Next, you are required to include
any [new participant](./Adding-participants).  
Since the minimum participant data was requested in the email, you should possess all necessary information to create a
new participant profile within the system.
It is essential to verify that the participant is not already present in the system by utilizing
the [filter](./Controls#filtering) function for search
purposes.

The team composition provided by the clubs indicates the participants who will be competing.
You may proceed to assign them the necessary roles as outlined in
the [needed role](./Tournament-definition#assigning-roles).
Subsequently, you can proceed with creating
the [teams](./Tournament-definition#team-creation)
in accordance with the order specified in the club's communication.

With an understanding of the total number of teams involved, you can begin organizing the tournament brackets,
positioning teams accordingly and determining how many levels are required until reaching the final match.

In addition to competitors, tournaments necessitate referees, organizers, and other personnel.
Ensure that all relevant information regarding these individuals is readily available and inputted into the system.

Lastly, once all individuals are registered in the system, it is time to
generate [accreditations](./Support-PDF-Files#Accreditations),
and affix lanyards for the creation of personalized access passes.
As preparations draw near completion for the tournament's conclusion, make arrangements for
issuing [diplomas](./Support-PDF-Files#Diplomas).

Before generating matches, check the tournament's estimated duration against the venue schedule and distribute
teams across the initial pools. The bracket arrows are created before team assignment, so organizers should check
pool balance themselves. Confirm the number of qualifiers and shiaijos before using the wizard; review the resulting
pool list and fixtures with the control-table staff.

These initial steps are primarily administrative and require a significant amount of time.
However, it is advisable to progress as far as possible before the tournament day arrives.

## During the day of the tournament

On the day of the tournament, participants will gather at your sports center for the event.
Your responsibility will include distributing badges and other necessary items.
It is essential at this stage to focus on accommodating your guests, with only a few organizers required to manage
incoming individuals.

<p align="center">
	<img src="./images/TournamentDistribution.svg" width="800" alt="Tournament Distribution"> 
</p>

### Supporting participants

Shortly before the tournament commences, you have the option to display
the [team assignments](./Support-PDF-Files#Team-List)
on a bulletin board or any other accessible platform for all participants.
Moreover, you have the option to release
the [list of groups](./Support-PDF-Files#Group-List) along
with the respective shiaijos assigned to each team.

Last, and only if applicable, you may then proceed with
presenting [diplomas](./Support-PDF-Files#Diplomas),
trophies, etc., to participants.

### Supporting control tables

To effectively manage each competition table, it is essential to have a laptop or tablet for software interaction.
This means that two devices and accounts will be required in this scenario.
Each device needs to select its
assigned [shiaijo](./Tournament-execution#Shiaijo-Selection)
to focus solely on the matches taking place at its designated table.
Utilize the [fight panel](./Tournament-execution#scores) to
monitor scores and make use of the
software's [timer](./Tournament-execution#timer) for
statistical purposes.
Once all matches are concluded, wait until the final match at any other shiaijos finishes before new matches are
scheduled.

It is advisable to have a manual timer as a backup along with any additional tools used during tournaments.
You can create
blank [Match Lists](./Support-PDF-Files#matches-sheets) in
PDF format for manual tracking using a pen.
Access to a printer is necessary as winners from previous levels will populate each subsequent championship tier.

At each table, verify the competitors and their order before recording a match. Finish each duel explicitly, then
review the pool ranking when prompted. If a ranking is tied, follow the published rules and use the application's
[draw resolution](./Tournament-execution#draw-resolution) where appropriate. Check the next phase and its shiaijo
assignments before calling the next teams.

### Supporting the Referees

If you have access to appropriate hardware, such as a projector or screen, you may utilize it to display the current status of the match to the referees.
For additional information, please refer to the section [Referee Support](./Referee-Support.md).

### Supporting the audience

While a kendo tournament can be quite captivating, it may present challenges for spectators to follow.
To facilitate the audience in keeping abreast of the scores, you have the option to share
a [QR Code](./Extra-features#Guest-Access) which grants
access to the scoring system.
Kindly download it as a PDF file and make it available in close proximity to the terrace area.

Following the conclusion of the tournament, you have the option to release
the [Match Lists](./Support-PDF-Files#matches-sheets)
containing all scores for reference purposes.
This allows interested parties, such as the audience, to access and track the final result of the event if desired.

## After the tournament

Consider sharing tournament results on
your [webpage](./Support-PDF-Files#publishing-your-tournaments-results-on-a-webpage).
Over time, your webpage will serve as an archive of all past tournaments held at your club.
Review the final ranking and match sheets first, correct any mistakes while editing is still possible, and keep
copies of the exports. Lock the tournament only after verification: locking prevents normal score editing and
disables new guest access.

# Swiss tournament: a complete three-round event

This example follows an eight-team event from registration to publication, using
the same teams and competitors as [Tournament Swiss](./Tournament-Swiss#match-examples).
Each team contains one competitor, so a team fight consists of one duel.

## Register the field and configure the tournament

Register any missing clubs and participants, create a tournament with **Swiss
System**, team size **1**, the desired duel duration and available shiaijos, then
configure the Swiss properties in the same form. Set the round count, tie-break
rule, and repeated-pairing preference there; assign these participants the
**Competitor** role and create their teams:

| Team | Competitor (surname, given name) |
|------|----------------------------------|
| Team 1 | Bernard, Paul |
| Team 2 | Colombo, Sempronio |
| Team 3 | Dupont, Pierre |
| Team 4 | Durand, Jacques |
| Team 5 | Evans, Harry |
| Team 6 | Fabbro, Caio |
| Team 7 | Férnandez, Fulano |
| Team 8 | Lopes Marques, Pedro |

Keep these team names when following the example. Automatic individual-team naming
may use the competitor's name; rename those teams if necessary.

Use **3 rounds**, **Buchholz** as the principal tie-break, and **Avoid repeated
pairings**. In the Custom scoring configuration set **3 points for a win and 1 for a draw**;
a loss gives 0. These match points determine pairing and ranking, separately from the recorded ippon statistics.
Verify the saved values before starting.
Announce the round count and tie-break rule to participants.

## Generate and finish round 1

Open the fight panel and use the wizard to initialize the teams. This is one
complete illustrative pairing sequence, consistent with the Swiss reference page.
Actual pairing orientation/order may differ with team ordering and tie-breaks;
follow the pairings generated by the application rather than forcing this table.

| Pairing | Duel result | Winner |
|---------|-------------|--------|
| Team 1 vs Team 2 | 2 MEN to 0 | Team 1 |
| Team 3 vs Team 4 | 0 to 2 MEN | Team 4 |
| Team 5 vs Team 6 | 2 MEN to 0 | Team 5 |
| Team 7 vs Team 8 | 0 to 2 MEN | Team 8 |

Use the timer and mark every duel as **finished**. Entering two ippon alone does
not finish a duel. Once the whole round is finished, the application generates
the next Swiss round automatically. No team is eliminated. Teams 1, 4, 5 and 8 now have **3 points** each;
Teams 2, 3, 6 and 7 have **0**.

## Complete round 2

The leading teams meet each other while the remaining teams continue playing:

| Pairing | Duel result | Match points granted |
|---------|-------------|----------------------|
| Team 4 vs Team 1 | 2 MEN to 0 | Team 4 +3 |
| Team 5 vs Team 8 | 1 MEN each, draw | Both +1 |
| Team 2 vs Team 3 | 2 MEN to 0 | Team 2 +3 |
| Team 7 vs Team 6 | 2 MEN to 0 | Team 7 +3 |

Finish drawn duels too; a Swiss draw does not itself require an extra deciding
duel. After round 2, Team 4 has **6 points**, Teams 5 and 8 have **4**, Teams 1,
2 and 7 have **3**, and Teams 3 and 6 have **0**.

Check that all fights are finished before proceeding. Do not rerun the initial
wizard to advance: recreating fights differs from progressing through Swiss rounds.

## Complete round 3 and verify the final ranking

| Pairing | Duel result | Match points granted |
|---------|-------------|----------------------|
| Team 4 vs Team 8 | 1 MEN each, draw | Both +1 |
| Team 5 vs Team 1 | 2 MEN to 0 | Team 5 +3 |
| Team 2 vs Team 7 | 2 MEN to 0 | Team 2 +3 |
| Team 3 vs Team 6 | 2 MEN to 0 | Team 3 +3 |

All **12 fights** are now completed; no fourth round is required. With Buchholz
selected, the final classification is:

| Place | Team | Competitor | Match points | Buchholz |
|-------|------|------------|--------------|----------|
| 1 | Team 4 | Durand, Jacques | 7 | 11 |
| 2 | Team 5 | Evans, Harry | 7 | 8 |
| 3 | Team 2 | Colombo, Sempronio | 6 | 9 |
| 4 | Team 8 | Lopes Marques, Pedro | 5 | 17 |
| 5 | Team 1 | Bernard, Paul | 3 | 20 |
| 6 | Team 3 | Dupont, Pierre | 3 | 13 |
| 7 | Team 7 | Férnandez, Fulano | 3 | 11 |
| 8 | Team 6 | Fabbro, Caio | 0 | 13 |

Buchholz sums the **final** match points of opponents faced. Team 4 faced Teams
3, 1 and 8: **3 + 3 + 5 = 11**. Team 5 faced Teams 6, 8 and 1:
**0 + 5 + 3 = 8**. Both leaders have 7 match points, but Team 4 wins the tie-break.
Buchholz never puts a lower match-points total above a higher one.

For these precise duel results, Jacques Durand has **5 MEN** (2 + 2 + 1), Harry
Evans has **5 MEN** (2 + 1 + 2), and Pedro Lopes Marques has **4 MEN** (2 + 1 + 1).
Check their participant statistics to confirm attribution. A personal participant
QR opens that competitor's statistics; the tournament guest QR opens live scores.

## Publish and close the event

Download the fight results and rankings as PDFs. Review the results before locking
the tournament; locking prevents further normal score editing and disables new
guest access. Once locked, generate the WordPress/blog code from the tournament
list and paste it into a Custom HTML block on your site. Archive the exported files.

For an odd field, see the [11-team bye example](./Tournament-Swiss#example-2-11-team-swiss-with-byes).
A bye grants match points without a real opponent; do not invent ippon against a
missing competitor. The application distributes byes starting at the end of the points-and-name pairing order,
avoiding a repeated recipient where possible.

# Senbatsu

To organize quick tournaments focused on competitors with lower skill levels, you can set up a Senbatsu tournament.

Begin by defining the tournament and selecting the Senbatsu option.
If desired, you may adjust the challenge distance, although keeping it at the default value is recommended.
For an individual event, set the team size to **1**, register the competitors, assign their **Competitor** roles
and create one team per person. Announce the challenge distance before starting: it limits which higher-ranked
opponents a challenger may select.

Next, access the match panel and select the `wizard` to establish the ladder structure,
allowing the system to automatically rank competitors based on their skills.
This ranking is derived from statistics collected over the past year;
therefore, it is essential to have conducted previous tournaments within the system for this feature to function
correctly.

The lowest-ranked competitor will initiate the tournament by challenging another participant.
The winner will ascend in rank and replace their opponent if that opponent held a higher position on the ladder.
Conversely, the loser will be disqualified immediately.
The tournament continues until all teams are eliminated, leaving only one victorious team.

For a worked progression, consider the [eight-team ladder](./Tournament-Senbatsu#match-example) with challenge
distance **3**. Team 8 starts at the bottom and challenges Team 6. If Team 8 wins, Team 6 is eliminated and Team 8
takes its position. Team 7 is then the lowest remaining team and selects an eligible opponent. Repeat by adding a
match, recording its scores and finishing the duel; check the updated ladder before choosing the next challenge.
In that example Team 5 is the final remaining team after seven matches.

The following example shows the first challenge and how the tournament continues after it:

<p align="center">
	<img src="./images/Senbatsu.gif" width="1200" alt="Senbatsu challenge"> 
</p>

> 🎬 **GIF walkthrough:** Open the Senbatsu matches view, run **Wizard** and confirm the warning. Use **Wizard** to order the teams and accept. Click **Add a new match**, drag an eligible opponent into the white position and add the match. Record **Men** and **Kote** for the challenger and finish the duel; the next challenge selector opens.

It’s important to note that in the final rankings,
the winning team may not necessarily be the one with the highest number of matches won;
rather, victory is determined by which team remains at the top of the ladder.
