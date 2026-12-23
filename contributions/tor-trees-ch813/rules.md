# Toronto Municipal Code · Chapter 813 · Trees — Rules review

This source review covers the provisions indexed in the Text file for this block (`text.md`, merged in richardsondx/lean-toronto-law at head `fa5f76ec94076e88e67e41afb101cefca822307b`, merge commit `c81891744239bb697ff863fc3fcd658f305059c8`). This review supplies expected behaviour for a Lean implementation. Implementation conformance and Lean execution remain pending. This record indexes and describes the provisions only. It reproduces no chapter text and no table values: the tree protection zone distances are described by the structure of the table that holds them, and the values themselves are read in the pinned policy document.

[Claim #2083](https://github.com/richardsondx/lean-canadian-law/issues/2083) · Registered block `tor-trees-ch813`

Reviewer status, stated plainly: Richardson (product owner) waived the separate independent reviewer requirement on Dec 23, 2026. Steward (separate model check) is the reviewer. No independent human approval is asserted.

## Source versions

| Source | Version used |
| --- | --- |
| Toronto Municipal Code Chapter 813, Trees, City Clerk's English consolidation | Dated September 1, 2026 in the page footers, 28 pages, sections 813-1 to 813-29, SHA-256 `44a50d169bf9d80dcc8f809e7383e8f6c31f4e5fd590b696c512df99aac95ae1`. |
| Tree Protection Policy and Specifications for Construction Near Trees, City of Toronto, Environment, Climate and Forestry, Urban Forestry | January 2025 edition, as printed on the document cover and page footers, 18 pages. PDF fetched from toronto.ca on Dec 23, 2026, SHA-256 `2456423c78910f57d25d1170a3a6424fe0e916972cd22fee91689e11257296d4`. |

Chapter 813 prints no tree protection zone distance table. Section 813-11 defines the Tree Protection Policy by reference, and permit conditions in sections 813-10, 813-15 and 813-21 point to it. The zone sizes therefore come from the policy, pinned above as its own source. A Rules extraction that uses any other edition of the policy, or the City's web table read on another date, is using a different source and must pin it the same way before its numbers are used.

## What this layer checks

The Rules layer states the expected behaviour an implementation must match, provision by provision, before any code is judged. It checks six things, in order:

1. Which route applies: Article II for trees on City streets, Article III for private trees. The two routes are never merged, and a result records which route produced it.
2. Whether the tree is protected under that route at all: a street tree at any size under Article II; a private tree at the chapter's diameter threshold, or planted as a condition of a permit, approval or order, under Article III.
3. For a private tree, whether an exception under section 813-13 removes the permit requirement. An exception result is checked and recorded, never assumed.
4. The application, review, refusal, issuance and conditions path for the route taken, with permits to destroy and permits to injure kept as separate checks throughout.
5. For any tree that stays, the tree protection zone: its size is an output of the pinned policy's Table 1, and whether the proposed work, including access routes and material storage, enters the zone decides whether an injury permit is needed.
6. The steps that follow a decision: notice, boundary tree notice and consent, appeals, and the Article IV enforcement route, each recorded separately from the permit decision itself.

A pass on one check supplies no evidence for another. In particular, a permit decision does not establish zone compliance during construction, and a zone calculation does not settle whether a permit was required.

## Typed quantities

An implementation for this block needs these quantities as distinct typed fields. Mixing any two of them is a defect this layer is meant to catch.

| Quantity | Unit or type | Used by |
| --- | --- | --- |
| Tree location class | one of: City street, private, boundary, neighbour | Route selection under Articles II and III; boundary and neighbour trees carry their own notice steps |
| Trunk diameter | centimetres, measured at 1.4 metres above the ground, per stem for a multi-stem tree | The Article III protection threshold; the policy Table 1 row selection |
| Protection status | one of: protected by size, protected by condition (planted under a permit, approval or order), not protected | Whether the permit route runs at all |
| Exception status | one of: none found, section 813-13 exception applies | Recorded before the Article III permit route is applied |
| Permit type | one of: destroy, injure, none required | Sections 813-20 and 813-21 are separate condition sets and are never substituted for each other |
| Tree protection zone distance | metres, an output of the pinned policy Table 1 lookup, measured from the outside edge of the tree base | Injury checks, protection plan checks, work-entry checks |
| Dripline distance | metres, the ground under the outermost branch tips | The ravine column comparison in the policy table |
| Zone column selected | one of: City-owned and private column, ravine and natural feature column | Part of the Table 1 lookup; selecting the column is recorded with the result |
| Application contents | presence or absence of each required item (arborist report, protection or replanting plan, site material the chapter and policy call for) | Application completeness; fee amounts are not part of this layer |
| Decision outcome | one of: issued, issued with conditions, refused | Recorded with the conditions where any attach |
| Appeal status | one of: none, appeal live, appeal decided | A decision with a live appeal is not reported as final |

Diameters and zone distances stay separate fields throughout. A zone distance is never used as a trunk diameter, and a dripline distance is never substituted for the table distance outside the ravine comparison the policy states.

## Expected behaviour by anchor, Chapter 813

| Anchor | Expected behaviour |
| --- | --- |
| § 813-3 | Definitions for Article II. Street tree route terms come from this section, not from § 813-11. |
| § 813-6 | Trees on City streets: a permit is required to injure or destroy a street tree of any size. The prohibited activities in this section are a separate check from the permit route; doing neither prohibited act does not remove the permit requirement, and holding a permit does not license a prohibited act outside its terms. |
| §§ 813-7 to 813-10 | The Article II path in order: application form and content, review and its criteria, refusal, and permit conditions. Each step is recorded; a conditions result under § 813-10 is not evidence the review criteria in § 813-8 were met. |
| § 813-11 | Definitions for Article III, including the Tree Protection Policy named by reference. Private tree route terms come from this section. |
| § 813-12 | Private trees: a permit is required at the chapter's diameter threshold, measured at 1.4 metres. A tree planted as a condition of a permit, approval or order is protected at any size. The threshold check and the condition check are separate routes to protection; failing the size check does not end the inquiry. |
| § 813-13 | Exceptions to the Article III permit requirement. Checked before the permit route is applied, and the exception relied on is named in the result. |
| §§ 813-14 to 813-16 | The Article III path in order: application form and content, the powers and duties of the deciding officer, and review criteria. |
| §§ 813-17 to 813-18.2 | Refusal, issuance, and issuance for healthy trees with additional conditions and notice. The healthy tree issuance route is a separate check from ordinary issuance; which route produced the permit is recorded. |
| §§ 813-19 to 813-19.1 | Notice, and boundary tree notice. A boundary tree decision without the notice and co-owner consent step is incomplete. A permit does not decide ownership and does not authorize entry on a neighbour's land. |
| § 813-20 | Permits to destroy: conditions, including the replacement planting and cash in lieu structure the section sets out. These conditions belong to destroy permits only. |
| § 813-21 | Permits to injure: conditions, including tree protection during the work. These conditions belong to injure permits only and are never read across to a destroy permit. |
| §§ 813-22 to 813-24 | Appeals, repeal and conflict. Appeal status is checked before a decision is reported as final. |
| §§ 813-25 to 813-29, Article IV | Inspection and entry, remedial action, orders to comply, offences and penalties. Enforcement is a separate route from the permit decision; a permit pass is no evidence about an enforcement result. |

## Expected behaviour, the policy Table 1 lookup

The zone lookup is a table lookup in the pinned policy (section 2, Table 1, Minimum Tree Protection Zone Determination), and it behaves as follows:

- The row is selected by trunk diameter band, with diameter measured at 1.4 metres above the ground. Selecting the band is part of the lookup, before any distance is read.
- The table carries two distance columns: one for City-owned and private trees, and one for trees in areas protected by the Ravine and Natural Feature Protection By-law. Selecting the column is part of the lookup.
- In the ravine column, the zone is the greater of the table distance and the dripline. The comparison is part of the result, not an afterthought.
- Distances are measured from the outside edge of the tree base, not from the trunk centre.
- Above the largest band, the distance grows in proportion to trunk diameter, at a steeper rate in the ravine column than in the City-owned and private column. An implementation must not cap the zone at the largest band's distance.
- The table states minimums. Urban Forestry may require a larger zone for a particular tree or site, so a table result is a floor, and a result that reports the minimum as the settled zone without recording that it is a minimum is incomplete.
- Where the full zone cannot be kept, the policy route is an injury permit with adjusted protection measures, such as horizontal root protection, under the policy's protection measures section. Silently shrinking the zone is a defect.
- The policy's prohibited activities list (section 2) defines what counts as entering a zone: construction and demolition activity, excavation, grade change, material and soil storage, vehicle and equipment movement, and the rest of that list. Access routes and storage areas are checked against the zone, not only the building footprint.

## Scope checks that bind this layer

- Zone sizes come only from the pinned policy edition above. The Chapter 813 text, a web summary, or the City's web table read on another date are not substitutes; the web table and the policy table are read as the same table only when both are pinned and compared, which this layer does not claim.
- Permit fees are not extracted in this layer. Chapter 813's General References point to Chapter 441 for tree permit fees; any amount belongs to a Chapter 441 extraction pinned to its own version.
- Ravine and natural feature trees sit under Chapter 658 as their own regime. The policy's ravine column sizes a zone; it does not turn a Chapter 658 question into a Chapter 813 one, and a Chapter 813 result for a lot inside a designated ravine area is incomplete without the boundary check the Text file names.
- Park trees route to Chapter 608, Article VII, not to Article II of this chapter.
- This block's layers are the review records in richardsondx/lean-toronto-law (`contributions/tor-trees-ch813/text.md`, `rules.md`, and the later layers), following the Chapter 363 pattern in that repo. The earlier Chapter 813 pilot (block `tor-813-12f`) keeps its own files under TorontoLaw/Ch813F in the central repo. The two tracks are separate: this layer does not replace, merge into, or re-verify the pilot files.
- By-law 402-2026 replaced "General Manager" with "Executive Director" in several Article II and III sections effective September 1, 2026, per the editor's notes in the pinned consolidation, while § 813-15 still carries the General Manager title. Officer titles are read section by section from the pinned consolidation, never from an older summary.

## Checks for the implementation revision

These checks use test inputs supplied by the reviewer. A diameter or a distance in a check is a test input, not a value read from the chapter or the policy table, and no table cell is reproduced here.

| Input | Expected reading |
| --- | --- |
| Private tree below the diameter threshold, not planted under any condition | Not protected under Article III. No permit route runs, and no zone lookup is performed. |
| Private tree below the threshold, planted as a condition of a development approval | Protected by condition. The permit route runs even though the size check failed. |
| Street tree of any size, Article III threshold applied to it | Defect. Street trees are protected at any size under Article II; the Article III threshold does not apply. |
| Work footprint outside the zone, access route and storage inside the zone | Injury permit route. A footprint-only check is incomplete; access and storage count as entry. |
| Tree inside a designated ravine area, zone read from the City-owned and private column | Defect. The ravine column and its dripline comparison are required. |
| Zone distance taken from the chapter text, a web page, or an unpinned policy edition | Defect. The pinned policy Table 1 is the only source for the distance. |
| Tree above the largest diameter band, zone reported as the largest band's distance | Defect. Above the band the distance grows in proportion to diameter. |
| Destroy permit issued, § 813-21 injury conditions applied to it | Defect. Sections 813-20 and 813-21 are separate condition sets. |
| Boundary tree, permit decided with no notice or consent step recorded | Incomplete. The §§ 813-19 and 813-19.1 steps are part of the route. |
| Decision under a live appeal, reported as final | Defect. Appeal status is recorded with the decision. |

## Reproduction

Download the Chapter 813 consolidation from the Municipal Code index on toronto.ca and run `shasum -a 256 1184_813.pdf`; the hash must match the Text file. Download the Tree Protection Policy and Specifications for Construction Near Trees from toronto.ca and run `shasum -a 256` on it; the hash must match the fingerprint in the source table above, and the cover must read January 2025. Read Table 1 in section 2 of the policy for any zone value; this record states the table's structure and behaviour only. Record the access date with any extraction.
