# League

# League with a final match

# Big tournament event

This is an example of how we have used this application on previous events. Use this example only as a guide that can
provide you some ideas for your event, but if something is not required from your side, please ignore it.

## Before the tournament

In this example, we are going to assume that you are preparing a big tournament where multiple clubs from multiple
cities (or countries) are invited. I assume that you have advertised in some way the event and all the interested clubs
know the rules of it. For example, people knows the time size of the event and which data must be provided.

You can add the tournament into the system now. For this example I am going to assume that this tournament will be on
championship mode. Add
the [rules](https://github.com/softwaremagico/KendoTournamentManager/wiki/Tournament-definition#Scoring-Rules), team
size, number of shiaijos, etc. If you
have some cool poster from the tournament, you
can [add it](https://github.com/softwaremagico/KendoTournamentManager/wiki/Support-PDF-Files#Accreditations) as an image
for the tournament. And also, if you have some advertisers you can compose an image with all of them and add it to the
tournament also. If is the case, also you can prepare
the [diploma structure](https://github.com/softwaremagico/KendoTournamentManager/wiki/Support-PDF-Files#Diplomas). All
this can be already ready.

Let's assume that you have an inscription process where each invited club sends you
the participants data and each team composition for the event. The way to collect this data is up to you, but for the
purpose of this example I am going to assume that is as simple as the club sends all data by mail. In any case, you have
beforehand multiple emails that at the end provides you a list of clubs with all members that will participate on this
tournament, and the team composition is already decided by the club.

Your next steps will be
to [introduce all clubs](https://github.com/softwaremagico/KendoTournamentManager/wiki/Adding-clubs) into the system. If
a club is already on the system, you skip this process for it. But probably you have one or more new clubs that must be
added.

Second, you need to add
any [new participant](https://github.com/softwaremagico/KendoTournamentManager/wiki/Adding-participants). As on the
email you have required the participant's minimum data you must have all needed to create the new participant entity on
the system. Ensure that the participant it is not already on the system using
the [filter](https://github.com/softwaremagico/KendoTournamentManager/wiki/Controls#Filter) option to search for it.

AS you also know the team composition, you know which participants will became competitors. Therefore you can add them
with
the [needed role](https://github.com/softwaremagico/KendoTournamentManager/wiki/Tournament-definition#assigning-roles).
And later you can create
the [teams](https://github.com/softwaremagico/KendoTournamentManager/wiki/Tournament-definition#team-creation)
respecting the order provided by the club's mail.

As you know the total number of teams, you can start preparing the tournament brackets, positioning the teams and
deciding how many levels are needed until the final match.

In a tournament, not only competitors are needed, but also referees, organizers, etc. You must have all this information
already, then add them to the system.

Last, remember that if everybody is on the system, it is time to print
the [accreditations](https://github.com/softwaremagico/KendoTournamentManager/wiki/Support-PDF-Files#Accreditations)
and [diplomas](https://github.com/softwaremagico/KendoTournamentManager/wiki/Support-PDF-Files#Diplomas).

All described before is the most administrative action, that takes lot of time. But you can advance as much as possible
before the day of the tournament.

## During the tournament

Now the day of the tournament has arrived. People arrive at your sport center where it will be celebrated, and you
start to distribute the accreditations, etc. The idea now is that you focus on your guests. And only some few organizers
must be needed to handle the people meanwhile arrives.

<p align="center">
	<img src="https://github.com/softwaremagico/KendoTournamentManager/wiki/images/TournamentDistribution.png" width="800" alt="Tournament Distribution"> 
</p>

If it is the case, now you can deliver the diplomas, trophies, etc.

## After the tournament

Publish on a webpage