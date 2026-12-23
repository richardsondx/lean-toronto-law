# City of Toronto Zoning By-law 569-2013 · Height, setbacks and angular planes — Logic lift

This lift turns the Rules review for this block (`rules.md`) into a decision procedure: an ordered evaluation that returns one finding per check, never a single pass for a lot. It follows the [Text](text.md) edition (office consolidation, Version Date: July 31, 2024, including City-wide Amendments up to April 30, 2026) and the Chapter 40 fingerprint pinned there. Implementation conformance and Lean execution remain pending. This record indexes and describes the regulations only. It reproduces no by-law text and no table values.

[Claim #2018](https://github.com/richardsondx/lean-canadian-law/issues/2018) · Registered block `tor-zoning-height-setbacks`

Reviewer status, stated plainly: Richardson (product owner) waived the separate independent reviewer requirement on Dec 23, 2026. Steward (separate model check) is the reviewer. No independent human approval is asserted.

## Evaluation order

1. Fix the lot's zone first: zone category and zone label from the zoning map, recorded with every later finding. No rule in this procedure runs before the zone is named. A lot whose zone is not established stays unresolved at this step and no later step runs for it.
2. Run the Chapter 5 all-zones checks alongside the zone chapter, not instead of it: height (5.10.40.10), setbacks (5.10.40.70), separation (5.10.40.80). A zone-chapter result never replaces a Chapter 5 result; both are recorded.
3. Height route: read the zone's .40.10 series together with the Height Overlay Map value for the lot (Chapters 990 and 995). If the overlay step has not been done, the height finding is incomplete, not failed and not passed. Where the zone carries a height exemption regulation (for example 10.20.40.11, 30.20.40.11), evaluate it as a separate check after the base height check, and record which route the result came from. Heights in metres and heights in storeys are compared in their own fields, never converted into each other.
4. Setback route: evaluate the zone's .40.70 series per lot line, front, rear and side kept separate. Then evaluate permitted encroachments (.40.60) and separation (.40.80) as their own checks. An encroachment finding never changes a setback finding. Where a setback exemption regulation exists (for example 30.20.40.71), it is a separate check with its own result.
5. Angular plane route: this step runs only for a zone whose setback series carries an angular plane. In the consolidation as indexed, that is the Commercial Residential zone (rear plane at 40.10.40.70(2)(E) and (3)(D), street plane at 40.10.40.70(2)(G), encroachment rule at 40.10.40.60(9)) and the Commercial Local material in Chapter 30. Each plane is checked from its own stated face or lot line. For every other zone, including all Chapter 10 residential sections, the step returns not applicable; applying a plane there is a defect, not a finding.
6. Tower route: where an overlay zone applies to the lot, evaluate the tower setback regulation (600.10.10) as its own check. Where no overlay applies, the step returns not applicable.
7. Override route, always last and always run: check for a Chapter 900 site-specific exception for the lot, a Chapter 150 specific use regulation for the proposed use, and a live Planning Act appeal for the zone chapter used. If any applies, the base-series findings are reported as overridden for that lot, with the overriding source named. A base-series pass with this step unrun is incomplete.

A finding is one of: satisfied, not satisfied, incomplete (a required input or step is missing), not applicable (the step does not reach this lot), or overridden (step 7). No step's finding supplies evidence for another step.

## Executable predicates

The following Lean 4 definitions cover selected branches only: the routing decisions above, not the regulation numbers themselves, which enter as caller-supplied facts. Callers supply the zone, whether the overlay step was done, whether the zone carries an angular plane series, and the step 7 facts.

```lean
namespace TorontoZoning

/-- The height finding is complete only when the zone series and the
    Height Overlay Map step were both read. -/
def heightComplete (zoneRead overlayRead : Bool) : Bool :=
  zoneRead && overlayRead

/-- The angular plane step applies only in a zone whose setback series
    carries a plane. Everywhere else it is not applicable, and applying
    it is a defect the caller must not produce. -/
inductive PlaneRoute
  | check
  | notApplicable

def planeRoute (zoneHasPlane : Bool) : PlaneRoute :=
  if zoneHasPlane then .check else .notApplicable

/-- A base-series result is final only when no Chapter 900 exception,
    no Chapter 150 use rule, and no live appeal overrides it. -/
def baseFinal (ch900 ch150 appealLive : Bool) : Bool :=
  !(ch900 || ch150 || appealLive)

end TorontoZoning
```

Here `heightComplete` models step 3's completeness rule only; it says nothing about whether the height itself complies. `planeRoute` models step 5's zone gate only; the plane geometry enters as resolved facts from the pinned chapter pages. `baseFinal` models step 7's reporting rule only.

## Limits

- The predicates model three routing branches: height completeness, the angular plane zone gate, and the override reporting rule. The per-zone regulation series, the plane geometry, the overlay values, and the exception contents are specified in prose above and in the Rules review, and stay unmodelled here.
- Regulation numbers enter this procedure as facts resolved against the pinned consolidation pages. Transcription of any regulation text or table, in any chapter, is outside this file.
- Zone, overlay, and appeal status are input facts, established upstream from the zoning map and the consolidation pages. This procedure consumes them; it does not prove them.
- This procedure returns findings per check. It does not issue a permit decision, and a satisfied finding on one check is not evidence about any other check or about the lot as a whole.

## Reproduction

Open the office consolidation chapter pages from the Zoning By-law 569-2013 homepage on toronto.ca and confirm the version line ("Version Date: July 31, 2024, including City-wide Amendments up to April 30, 2026") before using any locator. Reach the .40.10, .40.60 and .40.70 series for the zone in question from the chapter table of contents. Record the access date with any extraction. The Chapter 40 fingerprint in the Text file pins the chapter page used for the angular plane locators; pin any other chapter page the same way before using its numbers.
