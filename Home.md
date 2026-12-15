<img src="./images/logo.svg" width="800" alt="Kendo Tournament Manager NG" align="middle"> 

# What is Kendo Tournament Manager NG?

Kendo Tournament Manager NG is a versatile tool suitable for tournaments of various sizes, designed to streamline event
organisation for kendo clubs.
Drawing on experience gained from diverse competition structures over the past 15 years, this software has been rebuilt
from the ground up to offer enhanced flexibility, prioritising seamless integration with your club's specific needs.

## History of Kendo Tournament Manager NG

The history of Kendo Tournament Manager NG traces back to its predecessor, the Kendo Tournament
Generator [[1]](https://sourceforge.net/projects/kendotournament/files/) [[2]](https://github.com/softwaremagico/KendoTournament).
This latest version represents a complete reconstruction, leveraging modern technologies to transform it into a web
application rather than a desktop one.
This transition offers several advantages, including improved device compatibility and real-time score synchronisation
across different platforms through centralised cloud storage.

## What is Kendo Tournament Manager NG for?

The Kendo Tournament Manager NG serves as a comprehensive platform for individuals with technical skills who are seeking
to efficiently manage all aspects of their tournaments.
This tool is ideal for those looking to handle club members' statistics and provide them with valuable feedback such
as global rankings, achievements, and more. By using Kendo Tournament Manager NG, you can track all events within your club while
incorporating elements of gamification.

## Why use Kendo Tournament Manager NG?

Primarily, using a digital tablet instead of homemade paper sheets can greatly enhance your ability
to manage your preferred scoring system conveniently from anywhere and at any time.
In addition to this key benefit, there are several other advantages:

- When setting up a private tournament in your club, you can save significant time by preparing it in less than two
  minutes if all participants are already registered in the database. More information on how to do this can be
  found [here](./Tournament-definition).

- There are
  various [tournament modes](./Tournament-definition#types-of-tournament)
  available that can meet your needs or inspire new modes you may not have considered.

- During the tournament, you can efficiently update scores with just one click on your tablet. Detailed instructions on
  how to do this can be
  accessed [here](./Tournament-execution#scores).

- All scores are **synchronised in real time** across every connected device via WebSockets, so multiple shiaijos can
  be managed simultaneously from separate tablets without any manual data exchange.

- The system automatically calculates scoring
  and [rankings](./Statistics#Participant-ranking), which
  can be particularly helpful in medium to large
  tournaments where manual calculations could become cumbersome.

- You have the advantage of tracking the progress of your club members through
  various [statistics](./Statistics#Tournament-statistics)
  provided individually
  or by team. These statistics cover not only single tournament data but also global statistics accessible by
  participant. For more details, refer
  to [this link](./Statistics#Participants-statistics).

- **Bulk import** clubs and participants from CSV files — no need to enter data one by one when preparing for a
  tournament with many participants from different clubs.

- **PDF generation** lets you print club lists, team lists, match sheets, rankings, accreditations, and even
  personalised diplomas directly from the application.

- **Guest access via QR codes** allows spectators at the venue to follow live scores on their smartphones without
  needing an account.

- **[Tournament self-registration](./Tournament-Self-Registration)** lets competitors and referees sign up from a public
  QR code or link, without creating an account. Organizers can renew the link to revoke previously printed codes.

- By utilising these digital tools, you have the potential to increase participation from individuals in your events.

- To enhance participant engagement in your events, feedback can now be collected and utilised to create a more
  competitive environment where individuals can compare their performance.

- An [achievements system](./Statistics#Achievements) has been implemented to boost participation levels and reward
  consistent attendance and outstanding performance with hidden goals at normal, bronze, silver, and gold levels.

In addition to the previously mentioned technical advantages, it is important to note that Kendo Tournament Manager is a
free and open-source tool (AGPL-3.0) used by clubs across multiple countries.
This allows us to incorporate experience from various clubs and countries into a single platform.
Our goal is to develop an excellent tool that meets the needs of users in a wide range of situations.

## What is required to run this tool?

To operate this tool, proficiency in deploying applications on a server is required for cloud-based applications.
It is advisable to seek assistance within your club from someone knowledgeable about servers, clouds, and web
applications.
This tool functions as a standard web application and can be easily installed by individuals with some experience in the
field. The recommended installation method is [Docker](./installation/Installation-using-docker), which greatly simplifies the
process.

Additionally, you will need some hardware resources.
A server reachable by the devices used at the event is necessary. A public domain and Internet access are needed for
the public HTTPS/Let's Encrypt deployment, but a local-only trial does not require public Internet access after setup.
A basic Raspberry Pi device suffices if available, or alternatively, any cloud hosting solution
can be suitable.
The choice of solution and hardware lies with you as we solely provide the software.
Note that the server does not have to be hosted within your club;
it can reside in a professional setting or even on a home computer accessible online.

Accessing the system from your club only requires a tablet or laptop with an up-to-date browser; no specific
requirements are needed for these client devices apart from browser compatibility.
Mobile devices are not recommended for score entry because their small screen size and resolution make it challenging to
operate the scoring interface effectively. However, spectators can use mobile phones to follow live scores via the
[guest QR code feature](./Extra-features#Guest-Access).
