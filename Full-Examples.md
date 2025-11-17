# League

If your club doesn't have a large number of kendokas, organizing a league tournament may be the most suitable option for
your training sessions.
Assuming that you regularly hold leagues at your dojo and all the necessary data is already in the system.

Your initial step should involve setting up the league with its
specific [rules](https://github.com/softwaremagico/KendoTournamentManager/wiki/Tournament-definition#Scoring-Rules).
Determine the team size based on the league's duration; note that larger team sizes lead to quicker leagues.

Ensure that all new participants are registered in the system if their data is not already there, and if
needed, [register it](https://github.com/softwaremagico/KendoTournamentManager/wiki/Adding-participants).
Assign them their roles as outlined in
the [guidelines](https://github.com/softwaremagico/KendoTournamentManager/wiki/Tournament-definition#assigning-roles).

Next, proceed with
creating [teams](https://github.com/softwaremagico/KendoTournamentManager/wiki/Tournament-definition#team-creation).
You can add them manually, randomly, or in a balanced manner, depending on your strategy.
Ultimately, you will have a collection of teams.
Verify
the [time estimation](https://github.com/softwaremagico/KendoTournamentManager/wiki/Tournament-definition#fights-and-time-estimation)
for your league to ensure it can be completed within the allocated timeframe.

Once the league is nearly set up, it's time to create
the [matches](https://github.com/softwaremagico/KendoTournamentManager/wiki/Matches-generation#league), and kick off
your
tournament.
It's advisable to utilize the
integrated [timer](https://github.com/softwaremagico/KendoTournamentManager/wiki/Tournament-execution#timer) as it
offers more detailed statistics for each participant.

After all matches have concluded,
the [rankings](https://github.com/softwaremagico/KendoTournamentManager/wiki/Support-PDF-Files#Ranking) will be
revealed, showcasing the winner or
how [tie](https://github.com/softwaremagico/KendoTournamentManager/wiki/Tournament-execution#draw-resolution) can be
settled following standard Kendo procedures.

Consider posting the tournament outcomes on
your [website](https://github.com/softwaremagico/KendoTournamentManager/wiki/Support-PDF-Files#Publishing-your-tournament's-results-on-a-Webpage).
Over time, your webpage will become a repository of all previous tournaments organized by your club.

Please be reminded that it is possible to furnish each participant with
a [QR code](https://github.com/softwaremagico/KendoTournamentManager/wiki/Extra-Features#Competitor-Access) for the
purpose of monitoring their respective statistics.

# League with a final match

Feel free to explore various tournament formats and rules to suit your preferences.
For instance, you can design a league where teams with the highest scores compete in an additional match to determine
the ultimate tournament winner.

To implement this idea in your championship, but do not create a tournament as a league, but as a championship. Select
the
option for generating
the [maximum number of matches](https://github.com/softwaremagico/KendoTournamentManager/wiki/Tournament-definition#championship-options)
to simulate a league structure. Now select [two
winners](https://github.com/softwaremagico/KendoTournamentManager/wiki/Matches-generation#changing-the-number-of-winners-that-passes-the-first-level)
for the tournament, and the result must be something like the next picture:

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/Customized League.png" width="800" alt="Customized League"> 
</p>


As you can see, the league will be performed as usual, but when finished and extra match will be added to include the
desired final match.
Perform it and the results will be reflected in the ranking.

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
Include the [rules](https://github.com/softwaremagico/KendoTournamentManager/wiki/Tournament-definition#Scoring-Rules),
team size, number of shiaijos, etc.
If there exists an attractive poster for the tournament, you
may [attach it](https://github.com/softwaremagico/KendoTournamentManager/wiki/Support-PDF-Files#Accreditations) as an
image.
Furthermore, if there are any sponsors involved, you can create an image featuring all of them and include it in the
tournament materials as well.
If is the case, also you can prepare
the [diploma structure](https://github.com/softwaremagico/KendoTournamentManager/wiki/Support-PDF-Files#Diplomas). All
these preparations can already be completed.

Let's suppose that there is a registration process where each invited club provides participant information and team
compositions for the event.
The manner in which this data is collected is at your discretion;
however, for illustrative purposes here, I will assume that clubs simply send all required data via email.
In any case, you have received multiple emails in advance which conclude with a list of clubs containing all members
slated to participate in the upcoming tournament.
Each respective club has already determined the team compositions.

Your subsequent actions should
involve [entering all clubs](https://github.com/softwaremagico/KendoTournamentManager/wiki/Adding-clubs) into the
system.
If a club is already registered in the system, you may skip this step.
However, it is likely that there are one or more new clubs that need to be added.

Next, you are required to include
any [new participant](https://github.com/softwaremagico/KendoTournamentManager/wiki/Adding-participants).  
Since the minimum participant data was requested in the email, you should possess all necessary information to create a
new participant profile within the system.
It is essential to verify that the participant is not already present in the system by utilizing
the [filter](https://github.com/softwaremagico/KendoTournamentManager/wiki/Controls#Filter) function for search
purposes.

The team composition provided by the clubs indicates the participants who will be competing.
You may proceed to assign them the necessary roles as outlined in
the [needed role](https://github.com/softwaremagico/KendoTournamentManager/wiki/Tournament-definition#assigning-roles).
Subsequently, you can proceed with creating
the [teams](https://github.com/softwaremagico/KendoTournamentManager/wiki/Tournament-definition#team-creation)
in accordance with the order specified in the club's communication.

With an understanding of the total number of teams involved, you can begin organizing the tournament brackets,
positioning teams accordingly and determining how many levels are required until reaching the final match.

In addition to competitors, tournaments necessitate referees, organizers, and other personnel.
Ensure that all relevant information regarding these individuals is readily available and inputted into the system.

Lastly, once all individuals are registered in the system, it is time to
generate [accreditations](https://github.com/softwaremagico/KendoTournamentManager/wiki/Support-PDF-Files#Accreditations),
and affix lanyards for the creation of personalized access passes.
As preparations draw near completion for the tournament's conclusion, make arrangements for
issuing [diplomas](https://github.com/softwaremagico/KendoTournamentManager/wiki/Support-PDF-Files#Diplomas).

These initial steps are primarily administrative and require a significant amount of time.
However, it is advisable to progress as far as possible before the tournament day arrives.

## During the day of the tournament

On the day of the tournament, participants will gather at your sports center for the event.
Your responsibility will include distributing badges and other necessary items.
It is essential at this stage to focus on accommodating your guests, with only a few organizers required to manage
incoming individuals.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/TournamentDistribution.png" width="800" alt="Tournament Distribution"> 
</p>

### Supporting participants

Shortly before the tournament commences, you have the option to display
the [team assignments](https://github.com/softwaremagico/KendoTournamentManager/wiki/Support-PDF-Files#Team-List)
on a bulletin board or any other accessible platform for all participants.
Moreover, you have the option to release
the [list of groups](https://github.com/softwaremagico/KendoTournamentManager/wiki/Support-PDF-Files#Group-List) along
with the respective shiaijos assigned to each team.

Last, and only if applicable, you may then proceed with
presenting [diplomas](https://github.com/softwaremagico/KendoTournamentManager/wiki/Support-PDF-Files#Diplomas),
trophies, etc., to participants.

### Supporting control tables

To effectively manage each competition table, it is essential to have a laptop or tablet for software interaction.
This means that two devices and accounts will be required in this scenario.
Each device needs to select its
assigned [shiaijo](https://github.com/softwaremagico/KendoTournamentManager/wiki/Tournament-execution#Shiaijo-Selection)
to focus solely on the matches taking place at its designated table.
Utilize the [fight panel](https://github.com/softwaremagico/KendoTournamentManager/wiki/Tournament-execution#scores) to
monitor scores and make use of the
software's [timer](https://github.com/softwaremagico/KendoTournamentManager/wiki/Tournament-execution#timer) for
statistical purposes.
Once all matches are concluded, wait until the final match at any other shiaijos finishes before new matches are
scheduled.

It is advisable to have a manual timer as a backup along with any additional tools used during tournaments.
You can create
blank [Match Lists](https://github.com/softwaremagico/KendoTournamentManager/wiki/Support-PDF-Files#Fights-Sheets) in
PDF format for manual tracking using a pen.
Access to a printer is necessary as winners from previous levels will populate each subsequent championship tier.

### Supporting the Referees

If you have access to appropriate hardware, such as a projector or screen, you may utilize it to display the current status of the match to the referees. 
For additional information, please refer to the section [Referee Support](./Referee-Support.md).

### Supporting the audience

While a kendo tournament can be quite captivating, it may present challenges for spectators to follow.
To facilitate the audience in keeping abreast of the scores, you have the option to share
a [QR Code](https://github.com/softwaremagico/KendoTournamentManager/wiki/Extra-Features#Guest-Access) which grants
access to the scoring system.
Kindly download it as a PDF file and make it available in close proximity to the terrace area.

Following the conclusion of the tournament, you have the option to release
the [Match Lists](https://github.com/softwaremagico/KendoTournamentManager/wiki/Support-PDF-Files#Fights-Sheets)
containing all scores for reference purposes.
This allows interested parties, such as the audience, to access and track the final result of the event if desired.

## After the tournament

Consider sharing tournament results on
your [webpage](https://github.com/softwaremagico/KendoTournamentManager/wiki/Support-PDF-Files#Publishing-your-tournament's-results-on-a-Webpage).
Over time, your webpage will serve as an archive of all past tournaments held at your club.

# Senbatsu

To organize quick tournaments focused on competitors with lower skill levels, you can set up a Senbatsu tournament.

Begin by defining the tournament and selecting the Senbatsu option.
If desired, you may adjust the challenge distance, although keeping it at the default value is recommended.

Next, access the match panel and select the `wizard` to establish the ladder structure,
allowing the system to automatically rank competitors based on their skills.
This ranking is derived from statistics collected over the past year;
therefore, it is essential to have conducted previous tournaments within the system for this feature to function
correctly.

The lowest-ranked competitor will initiate the tournament by challenging another participant.
The winner will ascend in rank and replace their opponent if that opponent held a higher position on the ladder.
Conversely, the loser will be disqualified immediately.
The tournament continues until all teams are eliminated, leaving only one victorious team.

Examine this tournament format and evaluate various scenarios based on match outcomes:

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/Senbatsu.gif" width="800" alt="Senbatsu"> 
</p>

It’s important to note that in the final rankings,
the winning team may not necessarily be the one with the highest number of matches won;
rather, victory is determined by which team remains at the top of the ladder.

