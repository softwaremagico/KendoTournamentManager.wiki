# Enrolling people into the system

To enroll individuals in the system, participants are defined as individuals involved in a tournament,
regardless of whether they are competitors or kendokas.
Each participant only needs to be added once, and their information will be stored indefinitely.
Subsequently, you can assign a participant to a specific tournament by allocating roles, such as competitor or referee.

Adding a participant is simple; navigate to `Registry` and then `Participants`.
Here, a table displays all current participants, and you can easily add a new one by clicking the `+` button.

<img align="middle" src="./images/CreatingParticipant.gif" width="1200" alt="Creating a participant"> 

> 🎬 **GIF walkthrough:** Open **Registry → Participants**, click **Add**, enter the participant's first name, last name and ID number, select their club and click **Save**.

## Participants table icons

Actions depend on your permissions. Except for adding and the overall ranking, select a participant first;
editing and photos require an unlocked participant. See also [table controls](./Controls#tables).

| Icon | Action |
|---|---|
| <img src="./icons/plus.svg" width="24" alt="Add"> | Add a participant, or use [CSV import](#adding-participants-via-csv) from the form. |
| <img src="./icons/minus.svg" width="24" alt="Delete"> | Delete the selected participants after confirmation. |
| <img src="./icons/edit.svg" width="24" alt="Edit"> | Edit the selected participant. |
| <img src="./icons/camera.svg" width="24" alt="Photo"> | Take or manage the selected participant's [picture](#pictures). |
| <img src="./icons/bar_chart.svg" width="24" alt="Statistics"> | Open the selected participant's [statistics](./Statistics#participants-statistics). |
| <img src="./icons/competitors-classification.svg" width="24" alt="Ranking"> | Open the overall [participant ranking](./Statistics#participant-ranking); a selection is optional. |
| <img src="./icons/qr_code.svg" width="24" alt="QR code"> | Generate a QR code for the selected participant's [competitor access](./Extra-features#competitor-access). |

## Pictures

To capture images of the participants for use in the software on their accreditations and in the score panel,
follow these steps:

1. Select the participant you want to photograph and click on the `Camera` icon. You have an alternative path if you click on `Edit` when selecting a participant. 
   Look for a new button labeled `Photo` specifically for this purpose.

2. Upon clicking `Photo`, your camera will activate, displaying a red rectangle with a circle inside it.
   The **rectangle** marks the area for the **accreditation photo**, while the **circle** indicates the portion that will appear in
   the **score panel**. Adjust your framing accordingly.

3. You have the option to take multiple photos. Afterward, **choose the best one by using the select button**. Once you
   close the picture panel, you will return to the participant editing window where you can view and select your image.
   Remember to click `Update` to save all changes securely.

<p align="center">
	<img src="./images/ParticipantPicture.png" width="400" alt="Participant Picture"> 
</p>

> **Tip:** To expedite the process, consider using multiple devices such as mobile phones to capture images

#### Where this pictures will be available

As commented before, these pictures will be shown into
the [accreditation](./Support-PDF-Files#Accreditations) and
in the [score panel](./Tournament-execution#scores).
On the accreditation is easy to imagine the purpose, you have now a picture of the participant that will help you to
recognize it.

<p align="center">
	<img src="./images/AccreditationWithPhoto.png" width="400" alt="Accreditation with Photo"> 
</p>

In the score panel, participants with a photo on their profile will have it displayed, aiding in their recognition.
In cases where there is a mix of competitors with and without photos, the system will assign a unique code and color to
those without a photo for identification.

<p align="center">
	<img src="./images/LeagueWithParticipantPhoto.png" width="600" alt="League with Participant Photo"> 
</p>

> **Tip:** To enlarge a picture from a competitor in a match, simply double-click on it.

### Uploading a picture

Additionally, you can use images stored on your hard disk. Participants can submit their pictures via
email or another channel, which can then be uploaded using the `Upload` button. This proactive approach allows you to
organize all necessary data before the tournament begins, thereby reducing potential stress during the event.

### Removing the picture

If you wish to delete a picture, edit the participant's details and click on the `cross` icon located at the top right
of the photo.

<p align="center">
	<img src="./images/ParticipantWithPhoto.png" width="800" alt="Participant with Photo"> 
</p>

## Adding participants via CSV

Since version 2.19.0, when adding a new participant, there is a dedicated option available for uploading CSV files.

<img align="middle" src="./images/CSV-Participants.png" width="712" alt="Creating a participant"> 

To include a large number of participants in the system, CSV files may be utilized for this purpose.
CSV files are plain text documents that store tabular data. This importer separates fields with semicolons (`;`),
and each record is placed on a separate line.

The first line of the file must specify the fields to be inserted along with their order.
For participant insertion, the header should read:  `Name;Lastname;idCard;Club;ClubCity`.
The first line is used as the header. Header names are case-insensitive, may be reordered and may start with `#`.
The importer splits on semicolons; quoting does not protect a semicolon inside a value.
Create or import clubs first: the importer looks up the club by name and city and does not create it if not found.
A participant whose club cannot be resolved is rejected. An import error may occur after other rows were already
saved, so inspect the resulting participant list before correcting the file and retrying.

> **Note:** Participants are identified by their ID. If a participant with an existing ID is found in the database, they will be excluded from addition.

An example of a CSV file is provided below:

```
#Name; Lastname; idCard; Club; ClubCity
Mengano;López;00000001;Técnicos de Investigación Aeroterráquea;Valéncia
Fulano;Férnandez;00000002;Técnicos de Investigación Aeroterráquea;Valéncia
Zutano;Rodríguez;00000003;Técnicos de Investigación Aeroterráquea;Valéncia
```
Importing a participant registers the person; assign tournament roles and teams separately.

When selecting this option, the system will search for files with the '.csv' extension;
therefore, please ensure that the file extension is correctly designated.

> **Tip:** You can create Excel spreadsheets with the appropriate columns and customize them with your corporate identity.
> These spreadsheets can be shared with any club participating in your tournament.
