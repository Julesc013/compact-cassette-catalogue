# Compact Cassette Catalogue

C3 is a Windows application for cataloguing blank cassettes, recordings and tape decks.
It stores catalogues locally in XML files.

**[Download 1.2 Beta 1](https://github.com/Julesc013/compact-cassette-catalogue/releases/tag/v1.2.0b1)**
 · [Latest stable release, 1.1.2](https://github.com/Julesc013/compact-cassette-catalogue/releases/tag/v1.1.2)
 · [User guide](https://github.com/Julesc013/compact-cassette-catalogue/wiki)
 · [Report a problem](SUPPORT.md)

## Current status

The default branch carries the original 1.2 Beta 1 application source.
**1.2 stable is pending.** Use a backup copy of your catalogue when testing.
The [release board](TODO.md) tracks the remaining work.

[1.3 Alpha 5](https://github.com/Julesc013/compact-cassette-catalogue/tree/v1.3.0a5)
is an unpublished test checkpoint on the 1.x development line.
[2.x](https://github.com/Julesc013/compact-cassette-catalogue/tree/dev/2.x) is paused.
See the [branch policy](docs/governance/1x-current.md), [release notes](RELEASE_NOTES.md)
and [change history](CHANGELOG.md).

![An earlier version of C3 showing the catalogue interface](Resources/demonstration-screenshot.png)

## Who is it for?

*C3* is intended for tapeheads who may be finding it **difficult to manage their large collection** of cassettes and need a system for **indexing, sorting and searching**.

I created *C3* for myself because:
1. I prefer *aesthetically minimal j-cards* which are often devoid of useful information...
Which Dolby did I use when I recorded this?
2. I find it handy to be able to open up a list view of all my blank tapes, filter for the brand, type and length I want, and easily *select the perfect tape* for my new mix.

Note: *C3* is not geared towards *pre-recorded* tapes ([Discogs](https://www.discogs.com/ "Discogs - Music Database and Marketplace") does that job exceptionally) though it is fully capable.

## Why is it better?

This program provides many helpful features such as:
- *Search functionality* to assist in navigating large catalogues.
- *List views* to browse catalogued items.
- *Data visualisations* to track changes to the catalogue.

Many pieces of information can be stored about each **tape**, such as:
- Manufacturer/Brand
- Model/Name
- Series year
- Length
- Type
- Region
- Condition

And much more information can be stored about the **recordings** on each side, including:
- Deck model
- Input type
- Peak level
- Noise reduction
- Speed
- Bias and EQ
- Contents

You can even **catalogue your tape decks** (including their specifications).

*Catalogues are stored locally as XML files for ease of use. Treat the catalogues like you would a Word document, for example.*

## Getting started

Download the portable x86 executable for compatibility or x64 for 64-bit Windows.
Both 1.2 Beta 1 builds target .NET Framework 4.0. No installer or administrator
rights are required. Open the wiki using Help or F1.

Automatic update checks are off by default. If a check fails on an older version
of Windows, visit [GitHub Releases](https://github.com/Julesc013/compact-cassette-catalogue/releases)
in a browser. The [original validation record](RELEASE_VALIDATION_1.2.0.md)
lists the checks completed in May. XP SP3 runtime testing remains open.

**Copyright (c) 2019-2026 Jules Carboni**
