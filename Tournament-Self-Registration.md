# Tournament self-registration

Competitors and referees can register for a tournament from a public link or QR code without creating an account or logging in.

The signed invitation is the only authority for the public form. Anyone who has the link can submit a registration, so treat it like a password and share it only with the intended participants.

## Generating the invitation

1. Open the tournament list and select exactly one **unlocked** tournament.
2. Click the **self-registration** button in the tournament menu.
3. The popup shows a QR code and the public registration link. Copy the link or download the code as PNG/PDF to put it on a poster.

Generating the code requires view permission on tournaments. Renewing the link requires edit permission.

The following example selects a tournament, opens its registration QR code and downloads it as a PNG for sharing:

<img src="./images/RegistrationInvitation.gif" width="1200" alt="Generating and downloading a tournament registration QR code">

> 🎬 **GIF walkthrough:** Select the tournament, click **Open tournament registration**, and choose **Download PNG** in the QR popup to save the invitation for sharing.

### Choosing whether participants can select a team

Editors can use **Allow participants to choose a team** in the registration QR popup.
The setting is saved separately for each tournament and defaults to enabled. When
disabled, the public form hides team selection and ignores team preferences sent
directly to the registration API. Competitors can still register and organizers
can assign teams later. Changing the setting does not revoke the invitation or
change requests already submitted.

### Renewing a link

Click the renew icon in the QR popup to invalidate the current link and issue a new one. Renewal increments the tournament registration version, so previously printed links stop working immediately. The confirmation dialog explains this before the change is applied.

### Configuring invitation lifetime

A signed invitation is valid for **30 days** (`2592000000` milliseconds) from the time it is issued. To change the default:

- **Standalone backend:** Set `jwt.registration.expiration` in `application.properties` and restart the backend.
- **Docker Compose:** Set `JWT_REGISTRATION_EXPIRATION` in the deployment's `.env` and run `docker compose up -d` from that directory to apply the new value to the backend container.

Both settings use milliseconds. For example, use `604800000` for 7 days. The change applies to newly issued invitations; links already issued keep their original expiry. Use **Renew** to revoke them immediately and issue a link with the new lifetime.

## Participant form

Open the link, or scan the QR code, to reach:

```
<frontend-origin>/#/register?invitation=<signed-token>
```

The form is public: it does not redirect to the login screen. It asks for:

- ID card, name and lastname;
- optional email and phone, validated for format when provided;
- club, either an existing one or a new one (name, city and country);
- role: `COMPETITOR` or `REFEREE` (the default is `COMPETITOR`);
- preferred team, only when registering as `COMPETITOR`, the tournament uses teams (`teamSize > 1`), and the organizer permits team selection.

In the following example, **Hana Kendoka** fills in the form, proposes the club **Sakura Kendo**
and registers for a new team named **Sakura Red**. Her request is then submitted for review:

<img src="./images/SelfRegistration.gif" width="1200" alt="Filling in a tournament registration form and proposing a new team">

> 🎬 **GIF walkthrough:** Hana enters her ID, name and last name, chooses **Create a new club** and provides its details. She then chooses **New team**, enters **Sakura Red** and submits the form for review.

Senbatsu and other single-participant tournaments do not show the team selector. A `REFEREE` registration never creates or joins a team, even if the tournament uses teams.

The configuration endpoint returns tournament name, team size, club names/cities/countries, team names and free slots, and the two public roles. It does not return participant contact or ID-card data.

### Looking up an existing participant

Enter the ID card first and leave the field (for example, press **Tab**). If a
participant with that ID already exists in the invitation's organization, the
form can fill in their name, lastname and existing club. Only a club available
in the form is selected. Values already entered by the user are not replaced.

**A pending registration request is not yet a participant.** An ID appearing
only in **Administration → Registration reviews** will not be found until an
organizer approves the request and a participant record exists. An existing
participant does not need to be a competitor in this tournament to be found.
If there is no match, the lookup limit is reached, or the lookup fails, fill in
the form manually; the lookup does not prevent submission.

**Privacy:** anyone holding a valid invitation can use it to look up an ID and
learn the matching participant's name, lastname and club identifier. Share
invitations only with intended participants and renew a link if it has been
disclosed. The ID is sent in a POST body, not in the URL, and lookup responses
are not cached. Contact information and the submitted ID are not returned.

After submitting, the participant sees a generic confirmation that the request is awaiting review. No account or email verification is required. The response does not say whether the ID card belongs to an existing participant.

## Reviewing requests

Editors and administrators can open **Administration → Registration reviews**. The table shows the tournament, submitted participant and ID, role, club, proposed team, submission date, status and processing details. It initially shows pending requests; use the status filter to see approved or rejected history. The default columns are name, lastname, club, role, team, tournament and status; the remaining columns can be enabled from the column selector. Processed rows use the same visual style as locked tournaments.

Pending club and team proposals appear in the public selector for later registrants, marked as pending, so their reserved places remain visible.

The organizer must verify the submitted identity and the proposed club and team before approving. Approval applies the registration and creates or reuses the club and team together; rejection creates none. Both decisions retain the request and record who processed it and when. A processed request cannot be processed again.

Continuing the example above, the organizer approves **Hana's** request and checks its status.
After approval, the organizer opens the tournament's teams: **Hana now appears in Sakura Red**,
the team she proposed in her registration.
The organizers can still edit the team and its members to suit the tournament's configured team size.
Make these changes before the team is assigned to a match; see [team creation](./Tournament-definition#team-creation).

<img src="./images/RegistrationApproval.gif" width="1200" alt="Approving a registration request and checking the participant's team">

> 🎬 **GIF walkthrough:** Open **Administration → Registration reviews**, select Hana's pending request and click **Approve**. Switch the status filter to **Approved**, then open **Competitions → List**, select the tournament and open **Teams** to see Hana in **Sakura Red**.

### Registration reviews table icons

Select exactly one pending request; both actions are disabled while processing or for a processed request.
The status dropdown filters pending, approved, rejected or all requests. See [table controls](./Controls#tables)
for sorting and column selection.

| Icon | Action |
|---|---|
| <img src="./icons/check.svg" width="24" alt="Approve"> | Approve the selected request and apply its registration. |
| <img src="./icons/minus.svg" width="24" alt="Reject"> | Reject the selected request without creating its proposed data. |

## How existing data is handled

- Submission never modifies existing participants, clubs, roles or teams.
- Once approved, participants are matched by normalized ID card. An existing participant is reused without overwriting their personal data.
- The organizer can approve a role change after verifying the participant's identity. Organizer-assigned roles such as `ORGANIZER` or `VOLUNTEER` are preserved.
- Locked tournaments reject new registrations.

## Team assignment

When `teamSize > 1`:

- Pending competitor requests reserve a place in the requested team; rejected requests release it.
- The selector offers teams with available places, including pending reservations. A request for the last place is rejected with a clear message if another request has already taken it.
- Team names are unique within a tournament. An existing team is reused only if it has space; a full team is not silently replaced with another team.
- Club and team proposals are reviewed together with the request and created or reused only on approval.

Organizers can regenerate teams later for competitors who registered individually.

## Security and troubleshooting

The invitation is an HS512-signed JWT whose subject binds the tournament ID, tenant ID and registration version. The public endpoints validate the token before setting the tenant context, and they do not require an `Authorization` header.

The frontend keeps the token in the public URL fragment, but sends it to the API in the `X-Registration-Invitation` header so it never appears in API access logs. Public responses are marked `no-store`, and application logs redact JWTs and named secrets such as `token`, `password` and `api_key`. Treat the shared link as a password regardless.

### Request limits

In addition to the general limit of **30 public requests per minute** per client
IP, each IP can make **one registration submission attempt** and **five ID
lookups** in a rolling 30-second interval. The limits are independent. Attempts
count even if the request is invalid or registration fails. A rejected
submission returns HTTP 429 with `Retry-After` and the form displays an error;
an over-limit lookup is ignored so the user can enter the data manually.
The general per-minute limit can also reject requests.

| Backend property | Docker environment variable | Default |
| --- | --- | --- |
| `registration.public.action-window-seconds` | `REGISTRATION_PUBLIC_ACTION_WINDOW_SECONDS` | `30` |
| `registration.public.lookup-limit` | `REGISTRATION_PUBLIC_LOOKUP_LIMIT` | `5` |
| `registration.public.max-requests-per-minute` | `REGISTRATION_PUBLIC_MAX_REQUESTS_PER_MINUTE` | `30` |

Values must be positive integers. The action interval applies to both the
one-submission limit and the lookup limit. For Docker Compose, set the
variables in the deployment's `.env` or backend environment and recreate the
backend. The counters are in memory **per backend instance** and reset on
restart. Configure trusted proxies correctly and enforce a shared limit at the
gateway if running multiple instances. People behind the same public IP share
the limits.

Invitations may be up to 4096 characters, registration JSON up to 16 KiB,
request headers up to 16 KB, and name/ID fields have explicit maximum lengths.
Exactly one public role (`COMPETITOR` or `REFEREE`) must be submitted.

| Message | Meaning |
| --- | --- |
| Invalid, expired or tampered invitation | The link was changed, has expired, or was not generated by this server. |
| Registration invitation has been revoked | The link was superseded by a renewal. Ask the organizer for the new code. |
| Tournament is locked | The organizer locked the tournament. |
| ID does not autocomplete | The ID may belong only to a pending request, be unknown, or the lookup may be throttled or unavailable. Enter the information manually. |
| Registration rate limit | Another submission attempt came from the same IP recently. Wait and retry. |
| Missing fields / invalid club / invalid role | The submitted form failed validation. |

If a link stops working, ask the organizer to open the tournament QR popup and generate a fresh invitation.
