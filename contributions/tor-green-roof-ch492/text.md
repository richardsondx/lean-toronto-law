# Toronto Municipal Code · Chapter 492 · Green Roofs

**Text scope** — Green roof coverage rules in Chapter 492, Green Roofs: the requirement, exemption, application, approval and cash-in-lieu provisions (Articles I to III and V), the Toronto Green Roof Construction Standard (Article IV), and the Toronto Green Standard roof checks that now carry the roof rules for new planning applications. PDF page numbers start at 1.

[Claim #2152](https://github.com/richardsondx/lean-canadian-law/issues/2152) · [Registered block](https://github.com/richardsondx/lean-canadian-law/blob/main/docs/claim-catalog.json) `tor-green-roof-ch492`

**Prerequisites and review status** — The Ontario Building Code Toronto blocks and Chapter 363 (block `tor-ch363-building-permits`) are prerequisites. They must be recorded in the central ledger before this claim is eligible. Richardson (product owner) waived the separate independent reviewer requirement on Dec 23, 2026. Steward (separate model check) reviews. No independent human approval is asserted.

## Source fingerprint

The City Clerk's English consolidation is dated **November 9, 2017** in the page footers. It contains 17 pages and 9 articles (§§ 492-1 to 492-21). The SHA-256 covers the entire PDF. [Chapter 492 PDF](https://www.toronto.ca/legdocs/municode/1184_492.pdf) · [Municipal Code index](https://www.toronto.ca/city-government/by-laws-municipal-code/municipal-code/)

`e040e598e9cc88f7e5837f0799a91289c2e279fb6056d212727c7b4ca31bafd8`

Council adopted the chapter on May 27, 2009 by By-law 583-2009, passed under section 108 of the City of Toronto Act, 2006, per the history note and editor's note printed in the chapter. The chapter text is still posted on the City's Municipal Code site, but see the first scope check: the chapter is no longer in effect.

## Provision locations

The table of contents spans PDF pages 1–2. The table locates the provisions used in this task. Titles only; no chapter text is reproduced.

| Provision | PDF page | Subject |
| --- | ---: | --- |
| § 492-1 | 1, 3–5 | Definitions, including Available Roof Space (Article I, General) |
| § 492-2 | 6 | Green roofs required (Article II) |
| §§ 492-3–492-5 | 8 | Maintenance; permit required; exemption |
| §§ 492-6–492-7 | 9 | Application for approval; fees and charges (Article III) |
| § 492-8 | 9 | Purpose of Toronto Green Roof Construction Standard; relation to Ontario Building Code (Article IV) |
| § 492-9 | 10–13 | Toronto Green Roof Construction Standard; mandatory provisions |
| § 492-10 | 14 | Approval by Chief Building Official (Article V) |
| § 492-11 | 14 | Exemption or variation of coverage requirement by the Chief Planner |
| § 492-12 | 14 | Cash in lieu of construction of a green roof |
| §§ 492-13–492-17 | 15–17 | Green Roof Technical Advisory Group; qualifications; purpose; recommendations; meetings (Article VI) |
| § 492-18 | 17 | Changes to technical standards (Article VII) |
| § 492-19 | 17 | Chief Building Official to publish guideline (Article VIII) |
| §§ 492-20–492-21 | 17 | Offences; penalty (Article IX, Miscellaneous) |

## Scope checks for the next reviewer

- Chapter 492 is no longer in effect. The City's own guide, How Ontario's Planning Rules Have Changed (July 2026 version), states that as of November 3, 2025 the Province removed the City's authority to require green roofs and the Green Roof Bylaw is therefore no longer in effect, citing Order in Council 1374/2025. The City's Green Roof Bylaw page (date modified November 12, 2025) now describes the bylaw in the past tense, covering 2010 to 2025. Any Rules layer built on this Text index must be framed as the historical coverage rules, with the repeal date pinned, and must not present the coverage requirement as current law. [Planning rules guide](https://www.toronto.ca/wp-content/uploads/2026/07/96d1-how-ontarios-planning-rules-have-changed.pdf) · [Green Roof Bylaw page](https://www.toronto.ca/city-government/planning-development/official-plan-guidelines/green-roofs/green-roof-bylaw/)
- The live roof checks now sit in the Toronto Green Standard. Version 4 applies to planning applications received on or after May 1, 2022, per the City's TGS Version 4 training FAQ. Its roof measures include WQ 1.3 (On-site Green Infrastructure) and EC 2.3 (Green and Cool Roofs). A City staff report dated June 3, 2026 (Overview of Bill 98 Implications with Respect to Planning Matters) records interim changes to the Version 4 checklist after Bill 98, including EC 2.3 shifting from mandatory to interim voluntary, and notes the Green Roof Bylaw authority repeal. The reviewer must pin which checklist version applies to a given application date before extracting any roof rule. [TGS Version 4 FAQ](https://www.toronto.ca/wp-content/uploads/2022/07/96f5-CityPlanning-TGS4-Training-faq.pdf) · [Bill 98 overview](https://www.toronto.ca/legdocs/mmis/2026/ph/bgrd/backgroundfile-287471.pdf)
- Coverage percentages and the cash-in-lieu rate appear on the City's Green Roof Bylaw summary page, not as a table inside the chapter index above. This index records no coverage numbers; the reviewer must take them from § 492-2 and § 492-12 in the pinned consolidation and state the period they applied to.
- Section 492-8 ties the Toronto Green Roof Construction Standard to the Ontario Building Code. For any construction-standard rule, pin the applicable Ontario Building Code version, the same discipline as the Chapter 363 Text index.
- The chapter's General References point to Chapter 363 for building construction and demolition and to Chapter 415 for development of land. Green roof permit steps that run through a building permit application belong with the Chapter 363 route, not this chapter alone.

## Reproduction

Download the chapter PDF and run `shasum -a 256 1184_492.pdf`. Use `pdftotext -layout -f N -l N 1184_492.pdf -` with a page number from the index to locate the heading and check the printed date. The fingerprint pins the November 9, 2017 consolidation of Chapter 492 only. The repeal instrument (Order in Council 1374/2025), the City planning rules guide, and the Toronto Green Standard Version 4 checklists are separate sources the reviewer must pin for any statement about current effect.
