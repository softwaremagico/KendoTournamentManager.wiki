# Conducting a Tournament Across Multiple Shiaijos

Provided that your facilities have sufficient space and personnel, it is possible to operate multiple shiaijos simultaneously.
To achieve this, multiple devices must be connected to the same instance of this application.

## Shiaijo Selection

If you have a device that is assigned to one physical shiaijo, you can now filter
the matches based on the tool for this specific shiaijo.
A new option will appear near the standard filter, indicating the currently selected shiaijo.
By default, all shiaijos are included, but by clicking on them, you can switch between the available ones, filtering the
fights by the corresponding one.

<p align="center">
	<img src="./images/ShiaijoSelection.gif" width="1200" alt="Shiaijo Selection"> 
</p>

> 🎬 **GIF walkthrough:** In a tournament with two shiaijos, click the **Shiaijo** selector to cycle through shiaijo A, shiaijo B and all shiaijos. The displayed pools change with the selection.

Moreover, if you have multiple shiaijos and several devices, you can assign each device to a different shiaijo using
this feature.
This ensures that each device focuses on the correct matches, with data being exchanged automatically between the
devices.

## Data Synchronization

Data across shiaijos is updated via WebSockets while clients remain connected to the application.
If a device loses connectivity, reconnect and verify its displayed scores before continuing; do not assume that
an offline display has received every update.
This functionality offers several advantages:

- Individuals can use their mobile devices to [access the scoreboard](./Extra-features) and monitor
  the results.
- Each device at every shiaijo maintains the most current scores, enabling them to calculate and schedule subsequent pool matches in the championship based on
  ongoing match outcomes.

> **Note:** This synchronization is session-specific; therefore,
> if multiple tabs are open within the same browser and a score is updated in one tab, the data will not automatically refresh in the other tabs.
> To test this feature on a single computer, please use different browsers or a combination of standard and incognito sessions.

## Connection loss and queued scores

The current frontend can queue updates to **existing duels** on the device when it is offline or the backend cannot
be reached. The connection indicator reports offline, reconnecting, synchronizing and conflict states. A queued
score is not yet a confirmed server result and is not visible to other shiaijos.

1. If connectivity is lost, keep a record of results and avoid having another device edit the same duels.
2. Restore the connection and sign in again if required. The application retries queued duel updates while online
   and authenticated. Wait for synchronization and check the server's displayed results.
3. If a duel changed on the server since the local edit, a conflict panel identifies the duel. Compare the records:
   **Keep mine** sends the local version; **Use server** discards the queued local version. Resolve each conflict
   deliberately and verify the resulting score.

For example, if shiaijo A records a score during an outage while shiaijo B changes that same duel online, the
operator must review the conflict rather than assume that either display is authoritative. If the server's base
timestamp is unavailable, the application also treats the difference as a conflict.

This is not a general offline mode: the queue covers duel updates, not tournament creation, match generation or
every other action. Do not rely on advancement or rankings until connectivity is restored and scores are verified.
Pending scores and conflicts are kept in the browser's local storage and normally survive a reload; clearing site
data, using temporary private browsing, or unavailable/full storage can lose them. Resolve the queue before changing
organization or handing the browser to another user. Protect shared devices because this local data can contain
participant and result information.
