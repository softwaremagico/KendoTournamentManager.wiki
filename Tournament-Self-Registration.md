# Tournament self-registration

Since version **3.8.0**, competitors and referees can register for a tournament from a public link or QR code without creating an account or logging in.

The signed invitation is the only authority for the public form. Anyone who has the link can submit a registration, so treat it like a password and share it only with the intended participants.

## Generating the invitation

1. Open the tournament list and select exactly one **unlocked** tournament.
2. Click the **self-registration** button in the tournament menu.
3. The popup shows a QR code and the public registration link. Copy the link or download the code as PNG/PDF to put it on a poster.

Generating the code requires view permission on tournaments. Renewing the link requires edit permission.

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

- name, lastname and ID card;
- optional email and phone, validated for format when provided;
- club, either an existing one or a new one (name, city and country);
- role: `COMPETITOR` or `REFEREE` (the default is `COMPETITOR`);
- preferred team, only when registering as `COMPETITOR` and the tournament uses teams (`teamSize > 1`).

Senbatsu and other single-participant tournaments do not show the team selector. A `REFEREE` registration never creates or joins a team, even if the tournament uses teams.

The configuration endpoint returns only public data: tournament name, team size, club names/cities/countries, team names and free slots, and the two public roles. No participant, contact or ID-card data is exposed.

After submitting, the participant sees a generic confirmation that the request is awaiting review. No account or email verification is required. The response does not say whether the ID card belongs to an existing participant.

## Reviewing requests

Editors and administrators can open **Administration → Registration reviews**. The table shows the tournament, submitted participant and ID, role, club, proposed team, submission date, status and processing details. It initially shows pending requests; use the status filter to see approved or rejected history. The default columns are name, lastname, club, role, team, tournament and status; the remaining columns can be enabled from the column selector. Processed rows use the same visual style as locked tournaments.

Pending club and team proposals appear in the public selector for later registrants, marked as pending, so their reserved places remain visible.

The organizer must verify the submitted identity and the proposed club and team before approving. Approval applies the registration and creates or reuses the club and team together; rejection creates none. Both decisions retain the request and record who processed it and when. A processed request cannot be processed again.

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

Public registration is throttled per client IP to **30 requests per minute**; exceeding the quota returns HTTP 429 with a `Retry-After` header. Configuration and registration bodies are bounded: invitations may be up to 4096 characters, registration JSON up to 16 KiB, request headers up to 16 KB, name/ID fields have explicit maximum lengths, and at most two public roles (`COMPETITOR` and `REFEREE`) can be submitted.

| Message | Meaning |
| --- | --- |
| Invalid, expired or tampered invitation | The link was changed, has expired, or was not generated by this server. |
| Registration invitation has been revoked | The link was superseded by a renewal. Ask the organizer for the new code. |
| Tournament is locked | The organizer locked the tournament. |
| Missing fields / invalid club / invalid role | The submitted form failed validation. |

If a link stops working, ask the organizer to open the tournament QR popup and generate a fresh invitation.
