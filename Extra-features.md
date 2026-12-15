# Guest Access

A feature is available to grant secure access to individuals without needing individual accounts.
The system can create QR codes for temporary access instead.
Users can scan this QR code with their personal mobile devices to temporarily access various features.

### Public Access

This feature is designed for significant events where you want to offer attendees the ability to follow a tournament's
scores in real-time.
Rather than relying on costly and limited big screens in your sports facility, you can generate a unique QR code for
your tournament, convert it to PDF, and share it within the tournament area.
Anyone can scan this QR code with their mobile phone to keep track of the tournament scores.
To do so, simply select the desired tournament and click on the "Generate QR code" option located in the bottom menu of
the table.

The access session created for guest users has a predetermined duration set by the `jwt.guest.expiration` property (in
milliseconds), which defaults to 14400000 (four hours) in the standalone backend configuration.
Docker deployments may override it; the supplied Docker `.env` uses 3600000 (one hour).
Each time someone scans the QR code, different tokens are produced for individual users.

<p align="center">
	<img src="./images/GuestQR.gif" width="1200" alt="Guest QR"> 
</p>

> 🎬 **GIF walkthrough:** Select the tournament, click the guest QR code button, review the generated code and click **Close**.

Please note that this QR code only provides credentials for viewing scores of the chosen tournament.
Any attempt to access other parts of the application will direct guests back to the login screen.

> **Tip:** It is possible to revoke guest access by locking the tournament.
> When a tournament is locked, guest users are no longer able to access it.

The browser stores the session credential in an `HttpOnly` cookie, not in JavaScript local storage.
Only non-secret session metadata is stored locally. Private browsing may discard the session when closed.

> **Tip:** To completely disable guest user access, you can adjust the 'enable.guest.user' property to false.

### Competitor Access

Similarly, this feature is meant for internal use within your club, offering very long but temporary access to your
members to view their
own [statistics](./Statistics#Participants-statistics)
and [fights](./Statistics#Competitor's-fights) information
by receiving a token.
This enables competitors to track their progress without needing to create an account for each member from your club.
The duration of the session generated for a participant is determined by the `jwt.participant.expiration` property,
which defaults to 317098000000 milliseconds (approximately ten years). Issued tokens are also capped by
the participant account's expiration.

<p align="center">
	<img src="./images/CompetitorsQR.gif" width="1200" alt="Competitors QR"> 
</p>

> 🎬 **GIF walkthrough:** Open **Registry → Participants**, select a participant and click the QR code button to display their personal access code.

As with guest access, the browser session credential is an `HttpOnly` cookie; only non-secret session metadata
is stored locally. Private browsing may discard the session when closed. Treat the personal QR code as a secret.

### Tournament self-registration

Since version 3.8.0, an organizer can publish a signed QR code or link that lets competitors and referees register for a
tournament without an account or login. The public form reuses existing participants by ID card, offers existing clubs
and teams, and applies automatic team assignment when the tournament uses teams.

See [Tournament self-registration](./Tournament-Self-Registration) for the organizer workflow, invitation lifetime,
renewal, privacy notes and troubleshooting.
