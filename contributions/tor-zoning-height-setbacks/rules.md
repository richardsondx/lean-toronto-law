# City of Toronto Zoning By-law 569-2013 · Height, setbacks and angular planes — Rules review

This source review covers the base height, setback and angular plane regulation series indexed in the Text file for this block (`text.md`, merged in richardsondx/lean-toronto-law at head `5152264384d9c40c887e5648a84d97f380755b4b`, merge commit `dff95b0a224803c85b02b4bd547974f543fe5125`). This review supplies expected behaviour for a Lean implementation. Implementation conformance and Lean execution remain pending. This record indexes and describes the regulations only. It reproduces no by-law text and no table values.

[Claim #2016](https://github.com/richardsondx/lean-canadian-law/issues/2016) · Registered block `tor-zoning-height-setbacks`

Reviewer status, stated plainly: Richardson (product owner) waived the separate independent reviewer requirement on Dec 23, 2026. Steward (separate model check) is the reviewer. No independent human approval is asserted.

## Source versions

| Source | Version used |
| --- | --- |
| Zoning By-law 569-2013, office consolidation | Version Date: July 31, 2024, including City-wide Amendments up to April 30, 2026. Enacted May 9, 2013. |
| Chapter 40 page fingerprint | Chapter 40, Commercial Residential, section 40.10 page, fetched Dec 23, 2026, SHA-256 `99b6cb67a9a6add42aa244941c3fee54b99d9b25fb70ff07c8462e79cc11b1b` (221,650 bytes). |

No single fingerprint covers the whole by-law. A Rules extraction that uses a chapter other than Chapter 40 must pin that chapter page the same way before its numbers are used.

## What this layer checks

The Rules layer states the expected behaviour an implementation must match, regulation by regulation, before any code is judged. It checks five things, in order:

1. Which zone section applies to the lot, named explicitly for every rule used.
2. Which height route applies: the zone's .40.10 series read together with the Height Overlay Map (Chapters 990 and 995), never the zone regulation alone.
3. Which setback series applies (.40.70), and which permitted encroachments (.40.60) and separation rules (.40.80, and Chapter 5 at 5.10.40.80) modify it.
4. Whether an angular plane rule applies at all, and if so which zone's plane, kept inside that zone's setback series.
5. Whether a Chapter 900 site-specific exception or a Chapter 150 specific use regulation overrides the base series for the lot in question.

A pass on one check supplies no evidence for another. In particular, a height pass does not establish setback compliance, and a base-series pass does not settle a lot where an exception applies.

## Typed quantities

An implementation for this block needs these quantities as distinct typed fields. Mixing any two of them is a defect this layer is meant to catch.

| Quantity | Unit or type | Used by |
| --- | --- | --- |
| Zone category and zone label | category, from the zone chapter that applies | Every rule in this layer; the zone is recorded with each result |
| Permitted height | metres, and storeys where the regulation states both | .40.10 height series in each zone chapter, 5.10.40.10 |
| Height overlay value | the value the Height Overlay Map assigns to the lot | Read together with the .40.10 series; a missing overlay step is a defect |
| Main wall height | metres, under the Chapter 800 definition | Residential zone sections in Chapter 10 |
| Building setback, per lot line | metres, kept separate for front, rear, and side lines | .40.70 setbacks series, 5.10.40.70 |
| Separation distance | metres | .40.80 series, 5.10.40.80 |
| Encroachment allowance | metres or a permitted projection category | .40.60 permitted encroachments series |
| Angular plane | angle and the face or lot line it is measured from, zone-specific | 40.10.40.70(2)(E), (3)(D), (2)(G); 40.10.40.60(9); Chapter 30 Commercial Local material |
| Tower setback | metres, for the overlay tower rules | 600.10.10 |
| Exception status | one of: none found, Chapter 900 exception applies, Chapter 150 use rule applies, appeal live | Lot-level results; a base-series result is incomplete without it |

Heights in metres and heights in storeys stay separate fields throughout. A setback for one lot line is never substituted for another line.

## Expected behaviour by anchor

| Anchor | Expected behaviour |
| --- | --- |
| 5.10.40.10, 5.10.40.70, 5.10.40.80 | The Chapter 5 all-zones height, setback, and separation regulations apply across zones. An implementation checks them alongside the zone chapter, not instead of it. |
| 10.20.40.10 / 10.20.40.11 | Height and height exemptions for the RD zone. The exemption regulation is a separate check from the height regulation; a lot that fails the base height may still pass through the exemption route, and the route taken is recorded. |
| 10.20.40.20 / 10.20.40.30 | Building length and building depth for the RD zone, kept separate from height and from each other. |
| 10.20.40.70 / 10.20.40.80 | Setbacks and separation for the RD zone. |
| 10.10, 10.40, 10.60, 10.80 | The R, RS, RT, and RM sections each carry their own .40.10 height and .40.70 setbacks series. Numbers from one residential section are never applied to another. These sections carry no angular plane series. |
| 30.20.40.10 / 30.20.40.11 | Height and height exemptions for Chapter 30, Commercial. |
| 30.20.40.60 / 30.20.40.70 / 30.20.40.71 | Permitted encroachments, setbacks, and setback exemptions for Chapter 30, as three separate checks. The Commercial Local angular plane material sits in this chapter and is named with its zone when used. |
| 30.20.40.80 | Separation for Chapter 30. |
| 40.10.40.10 | Height for Chapter 40, Commercial Residential, read with the Height Overlay Map step above. |
| 40.10.40.60 | Permitted encroachments for Chapter 40, including the angular plane encroachment rule at 40.10.40.60(9). An encroachment pass does not change the setback result; both are recorded. |
| 40.10.40.70 | Setbacks for Chapter 40, including the rear angular plane at 40.10.40.70(2)(E) and (3)(D) and the street angular plane at 40.10.40.70(2)(G). Each plane is checked from its own stated face or line. |
| 600.10.10 | Tower setback regulations for overlay zones, applied only where the overlay applies to the lot. |

## Scope checks that bind this layer

- Angular planes are zone-specific, not city-wide. In the consolidation as read, the 45 degree angular plane regulations sit in the Commercial Residential zone and in the Commercial Local zone material in Chapter 30. An implementation must name the zone for every angular plane rule and must not generalise the plane to residential lots.
- The height number for a lot often comes from the Height Overlay Map read together with the zone's .40.10 regulation. The zone regulation alone does not settle a lot's permitted height.
- Chapter 900 site-specific exceptions override the base series for individual lots, and Chapter 150 adds specific use regulations that can change the base numbers for a use. Any lot-level claim needs the exception check.
- Parts of the by-law have been under Planning Act appeal since enactment. Where an appeal is live, the former municipal by-law may still govern a lot. Appeal status is checked for the zone chapter being extracted.
- Height and setback words (height, building setback, main wall, average elevation of ground) are defined terms in Chapter 800, Definitions. Definitions come from Chapter 800, not from the zone chapters.
- Former municipal by-laws (for example By-law 438-86) are separate sources and are out of scope for this base layer.

## Checks for the implementation revision

| Input | Expected reading |
| --- | --- |
| Lot in a Chapter 10 residential section, angular plane rule applied from Chapter 40 | Defect. The residential sections carry no angular plane series; the plane must not be generalised. |
| Height checked from the zone .40.10 series only, no Height Overlay Map step | Incomplete. The overlay step is required before a permitted height is stated. |
| RD zone lot, base height failed, exemption at 10.20.40.11 not checked | Incomplete. The exemption route is a separate check and its result is recorded. |
| Chapter 40 lot, rear angular plane at 40.10.40.70(2)(E) checked, street angular plane at (2)(G) not checked | Incomplete. Each plane is checked from its own face or line. |
| Encroachment allowed under 40.10.40.60, setback result changed to match | Defect. Encroachment and setback stay separate results. |
| Lot with a Chapter 900 exception, base series reported as the final answer | Defect. The exception overrides the base series for that lot. |
| Setback for the front lot line used for the rear lot line | Defect. Setbacks are kept per lot line. |

## Reproduction

Open the office consolidation chapter pages from the Zoning By-law 569-2013 homepage on toronto.ca and confirm the version line ("Version Date: July 31, 2024, including City-wide Amendments up to April 30, 2026") before using any locator. Reach the .40.10, .40.60 and .40.70 series for the zone in question from the chapter table of contents. Record the access date with any extraction. The Chapter 40 fingerprint in the Text file pins the chapter page used for the angular plane locators; pin any other chapter page the same way before using its numbers.
