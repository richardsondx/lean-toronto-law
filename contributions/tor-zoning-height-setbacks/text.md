# City of Toronto Zoning By-law 569-2013 · Height, setbacks and angular planes

**Text scope** — Base height, setback and angular plane rules in Zoning By-law 569-2013: the height and setback regulation series inside each zone chapter (the .40.10 height series, the .40.60 permitted encroachments series and the .40.70 setbacks series), the all-zones regulations in Chapter 5, and the angular plane regulations that sit inside the setback series of the Commercial Residential (Chapter 40) and Commercial (Chapter 30) zones. Site-specific exceptions in Chapter 900 are out of scope for this base index. Locators are regulation numbers; the by-law is published as web pages and chapter PDFs, not one paginated book.

[Claim #2015](https://github.com/richardsondx/lean-canadian-law/issues/2015) · [Registered block](https://github.com/richardsondx/lean-canadian-law/blob/main/docs/claim-catalog.json) `tor-zoning-height-setbacks` · [Task brief](https://github.com/richardsondx/lean-canadian-law-site/blob/dde0d5541f25ddc19a962064c167583417693203/data/building.json)

**Prerequisites and review status** — The Ontario Building Code Toronto blocks and Chapter 363 (block `tor-ch363-building-permits`) are prerequisites. They must be recorded in the central ledger before this claim is eligible. Richardson (product owner) waived the separate independent reviewer requirement on Dec 23, 2026. Steward (separate model check) reviews. No independent human approval is asserted.

## Source

The City-wide Zoning By-law 569-2013 was enacted on May 9, 2013. The City publishes it as an office consolidation: the consolidation pages state "Version Date: July 31, 2024, including City-wide Amendments up to April 30, 2026", and that amendments have been incorporated, with the original by-law and amendments held by the City Clerk. The City also notes the by-law was appealed under section 34(19) of the Planning Act, and that the Chief Building Official and the Committee of Adjustment apply it to applications filed after enactment. [Zoning By-law 569-2013 office consolidation, Chapter 10 page](https://www.toronto.ca/zoning/bylaw_amendments/ZBL_NewProvision_Chapter10_20.htm)

No single SHA-256 fingerprint covers the whole by-law. The consolidation is a set of chapter pages, and no whole-by-law PDF fingerprint exists. The chapter fingerprint below pins the chapter page that carries the angular plane locators used in this index.

## Source fingerprint

Chapter 40, Commercial Residential, section 40.10 page of the office consolidation, fetched Dec 23, 2026: [Chapter 40 page](https://www.toronto.ca/zoning/bylaw_amendments/ZBL_NewProvision_Chapter40_10.htm). The SHA-256 covers the entire HTML page as served on that date (221,650 bytes). The page carries the version line above and the 40.10.40.60 and 40.10.40.70 series indexed below.

`99b6cb67a9a6add42aa244941c3fee54b99d9b25fb70ff07c8462e79cc11b1b9`

Verified chapter list (table of contents on the consolidation pages): Chapter 1 Administration; Chapter 2 Compliance with this By-law; Chapter 5 Regulations Applying to all Zones; Chapter 10 Residential; Chapter 15 Residential Apartment; Chapter 30 Commercial; Chapter 40 Commercial Residential; Chapter 50 Commercial Residential Employment; Chapter 60 Employment Industrial; Chapter 80 Institutional; Chapter 90 Open Space; Chapter 100 Utility and Transportation; Chapter 150 Specific Use Regulations; Chapter 200 Parking Space Regulations; Chapter 220 Loading Space Regulations; Chapter 230 Bicycle Parking Space Regulations; Chapter 280 Special Districts - Downtown; Chapter 300 Special Districts - Centres; Chapter 400 Special Districts - Avenues; Chapter 500 Special Districts - Heritage; Chapter 600 Regulations for Overlay Zones; Chapter 800 Definitions; Chapter 900 Site Specific Exceptions; Chapter 970 Appendices; Chapter 990 Zoning By-law Map; Chapter 995 Overlay Maps.

## Regulation locations

Regulation titles only; no by-law text is reproduced. The .40 series is the Principal Building Requirements block inside each zone section.

| Regulation | Subject |
| --- | --- |
| 5.10.40.10 | Height (Chapter 5, regulations applying to all zones) |
| 5.10.40.70 | Setbacks (Chapter 5) |
| 5.10.40.80 | Separation (Chapter 5) |
| 10.5 | Regulations Applying to the Residential Zone Category (Chapter 10) |
| 10.20.40.10 / 10.20.40.11 | Height; Height Exemptions (RD zone) |
| 10.20.40.20 / 10.20.40.30 | Building Length; Building Depth (RD zone) |
| 10.20.40.70 / 10.20.40.80 | Setbacks; Separation (RD zone) |
| 10.10, 10.40, 10.60, 10.80 | R, RS, RT and RM zone sections; each carries its own .40.10 height and .40.70 setbacks series |
| 30.20.40.10 / 30.20.40.11 | Height; Height Exemptions (Chapter 30, Commercial) |
| 30.20.40.60 / 30.20.40.70 / 30.20.40.71 | Permitted Encroachments; Setbacks; Setbacks Exemptions (Chapter 30) |
| 30.20.40.80 | Separation (Chapter 30) |
| 40.10.40.10 | Height (Chapter 40, Commercial Residential) |
| 40.10.40.60 | Permitted Encroachments, including the angular plane encroachment rule at 40.10.40.60(9) |
| 40.10.40.70 | Setbacks (Chapter 40), including the rear angular plane at 40.10.40.70(2)(E) and (3)(D) and the street angular plane at 40.10.40.70(2)(G) |
| 600.10.10 | Tower setback regulations (Chapter 600, overlay zones) |

## Scope checks for the next reviewer

- Angular planes are zone-specific, not city-wide. In the consolidation as read, the 45 degree angular plane regulations sit in the Commercial Residential zone (40.10.40.70(2)(E), (3)(D) and (2)(G)) and in the Commercial Local zone material in Chapter 30. Chapter 10's residential zone sections (10.10, 10.20, 10.40, 10.60, 10.80) carry height, main wall height, building depth and setback rules and no angular plane series. A Rules extraction must name the zone for every angular plane rule and must not generalise the plane to residential lots.
- The height number for a lot often comes from the Height Overlay Map (Chapters 990 and 995) read together with the zone's .40.10 regulation. The zone regulation alone does not settle a lot's permitted height; the reviewer must record the overlay step.
- Chapter 900 site-specific exceptions override the base series for individual lots, and Chapter 150 adds specific use regulations that can change the base numbers for a use. This index covers the base rules only; any lot-level claim needs the exception check.
- Parts of the by-law have been under Planning Act appeal since enactment, per the City's own note on the consolidation pages. Where an appeal is live, the former municipal by-law may still govern a lot. The reviewer must check appeal status for the zone chapter being extracted.
- Height and setback words (height, building setback, main wall, average elevation of ground) are defined terms in Chapter 800, Definitions. Extract definitions from Chapter 800, not from the zone chapters.
- Former municipal by-laws (for example By-law 438-86) still appear in variance decisions for some downtown lots. They are separate sources and are out of scope for this base index.

## Reproduction

Open the office consolidation chapter pages from the Zoning By-law 569-2013 homepage on toronto.ca and confirm the version line ("Version Date: July 31, 2024, including City-wide Amendments up to April 30, 2026") before using any locator. Use the table of contents on a chapter page to reach the .40.10, .40.60 and .40.70 series for the zone in question. Record the access date with any extraction, since the consolidation changes as amendments are incorporated. The Chapter 40 fingerprint above pins the chapter page used for the angular plane locators; a Rules extraction that uses another chapter must pin that chapter page the same way.
