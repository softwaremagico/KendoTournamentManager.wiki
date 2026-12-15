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
