# Adding new clubs to the system

To begin, the first step is to establish one or more clubs.
If you plan on using the application internally, creating your own club is enough.
However, if you intend to use the application for a tournament, you must include any other participating clubs.

A club serves as a way to organize participants and competitors.
This becomes particularly beneficial because it allows for the generation of statistics at the club level,
enabling performance comparisons between different clubs.

Creating a club is straightforward.
Access the `Registry` option in the main menu and then choose `Clubs` from the secondary menu.
This selection will direct you to the clubs view where you can add, remove, or edit any club as
needed.

<img align="middle" src="./images/CreatingClub.gif" width="1200" alt="Creating a club"> 

> 🎬 **GIF walkthrough:** Open **Registry → Clubs**, click **Add**, enter the club name, country and city, and click **Save**. The new club appears in the list.

## Clubs table icons

Select rows before using actions that operate on clubs. Available actions depend on your permissions.
For sorting, filtering and column selection, see [table controls](./Controls#tables).

| Icon | Action |
|---|---|
| <img src="./icons/plus.svg" width="24" alt="Add"> | Add a club. The form also supports [CSV import](#adding-clubs-via-csv). |
| <img src="./icons/minus.svg" width="24" alt="Delete"> | Delete the selected clubs after confirmation. |
| <img src="./icons/edit.svg" width="24" alt="Edit"> | Edit the selected club; select exactly one. |
| <img src="./icons/competitors-classification.svg" width="24" alt="Club ranking"> | Show the competitors' ranking for the selected club. See [club ranking](./Statistics#club-ranking). |

When setting up a club, input the data as needed.
The fields are self-explanatory, so specific details are not necessary.

## Adding Clubs via CSV

Since version 2.19.0, when adding a new club, there is a dedicated option for uploading CSV files.

<img align="middle" src="./images/CSV-Clubs.png" width="396" alt="Creating a club"> 

Upon selecting this option, the system will search for files with the '.csv' extension; therefore, please ensure that the file extension is correctly set.

To add a substantial number of clubs or to import them from an external system, you may utilize CSV files for this purpose.
CSV files are plain text files that store tabular data. This importer separates fields with semicolons (`;`),
and each record occupies a separate line.

The first line of the file specifies the fields to be inserted along with their order.
For club insertion, the header should be:

```
Name; Country; City; Address; Phone; Email; Web;
``` 

The first line is used as the header. Header names are case-insensitive, may be reordered and may start with `#`.
Use the fields shown above for this example. The importer splits on semicolons; quoting does not protect a semicolon
inside a value, so do not include one in a field.

> **Warning:** Clubs are matched by name and city. Importing an existing club updates its record with the
> imported values rather than creating a duplicate. Review the file and back up your data before a bulk update.

An example of a CSV file is as follows:

```
#Name; Country; City; Address; Phone; Email; Web;
Técnicos de Investigación Aeroterráquea;Spain;Valéncia;;;;
Il Clan dei Camorristi;Italy;Castello D'Aversa; via 1; +32555666777;clan@camorristi.it;https://dei-camorristi.it;
Cobra Kai; USA; Los Angeles; All-Valley 1;;;
Le Club des Gourmets; France; Cassis;
Nihon Bunka Kurabu;Japan; Osaka
Três Grandes; Portugal; Oporto
Trojans; Greece; Minos;
Die Greifen; German; Berlin
```

> **Tip:** You can create Excel spreadsheets with the appropriate columns and customize them with your corporate identity.
> These spreadsheets can be shared with any club participating in your tournament.

# What to do if a competitor switches from one established club to another.

When a competitor changes clubs, review the existing participant record rather than blindly creating a duplicate.
Select the participant in **Registry → Participants**, edit the record and choose the new club if the record is
editable. The participant and their existing fight history remain the same.

The application associates a participant with a club; do not assume that changing that association preserves a
separate historical club membership for every past event. Review club-filtered rankings and export any reports you
need before changing it. CSV imports reject an already registered ID card, and creating a second record also splits
the person's statistics and may conflict with identity uniqueness. See [participant management](./Adding-participants).
