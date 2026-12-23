# City of Toronto Zoning By-law 569-2013 · Height, setbacks and angular planes — Meaning

This file states what the [Logic](logic.md) predicates establish, and what they do not. The predicates are small tests of the routing branches in the [Rules review](rules.md), against the [Text](text.md) edition (office consolidation, Version Date: July 31, 2024, including City-wide Amendments up to April 30, 2026). Append the Lean block below to the one in Logic and run Lean 4.23.0. This record indexes and describes the regulations only. It reproduces no by-law text and no table values. Every case below is a routing case: it exercises which check runs and whether a result may be reported as final, and it asserts no number from the by-law.

[Claim #2022](https://github.com/richardsondx/lean-canadian-law/issues/2022) · Registered block `tor-zoning-height-setbacks`

Reviewer status, stated plainly: Richardson (product owner) waived the separate independent reviewer requirement on Dec 23, 2026. Steward (separate model check) is the reviewer. No independent human approval is asserted.

## Paired observations

| Logic branch | Positive and negative cases | Expected distinction |
| --- | --- | --- |
| Height completeness (Logic step 3) | Zone .40.10 series read, Height Overlay Map step done. Same lot, overlay step not done. | The first height finding may be reported as a finding. The second is incomplete: the zone series alone never settles a lot's permitted height, and an incomplete finding is neither a pass nor a fail. |
| Angular plane gate (Logic step 5) | A Commercial Residential lot, where the setback series carries the rear and street planes. A Chapter 10 residential lot, where no section carries a plane series. | The plane step runs for the first lot, once per plane, each from its own face or line. For the second lot the step is not applicable; a plane result reported there is a defect in the implementation, not a finding about the lot. |
| Override reporting (Logic step 7) | A lot whose base series passes, no exception found. The same lot with a Chapter 900 site-specific exception. The same lot under a live Planning Act appeal for its zone chapter. | Only the first result is final. The exception case is reported as overridden, with the exception named. The appeal case is reported as overridden, because the former municipal by-law may still govern the lot. |
| Separation of findings (Logic steps 2 and 4) | A lot passing its Chapter 5 height check and failing its zone setback check. A lot whose encroachment is permitted and whose setback fails. | Both findings stand, side by side. No pass in one check repairs a fail in another, and a permitted encroachment never changes the setback finding. |

```lean
open TorontoZoning
example : heightComplete true true = true := by decide
example : heightComplete true false = false := by decide
example : heightComplete false true = false := by decide
example : planeRoute true = PlaneRoute.check := by decide
example : planeRoute false = PlaneRoute.notApplicable := by decide
example : baseFinal false false false = true := by decide
example : baseFinal true false false = false := by decide
example : baseFinal false true false = false := by decide
example : baseFinal false false true = false := by decide
```

## What this establishes, and what it does not

- The executable checks cover the three modelled routing branches only: height completeness, the angular plane zone gate, and the override reporting rule. They establish that an implementation routes lots to the right checks and reports findings at the right strength.
- They establish nothing about any regulation's content: no height, setback, separation, encroachment, or plane value is checked here, and no lot is found compliant or non-compliant by these examples.
- Zone, overlay, exception, and appeal status enter as facts resolved upstream against the zoning map and the pinned consolidation pages. A wrong input fact produces a correctly routed, wrong finding; this layer does not catch that.
- Fee, discretion, Committee of Adjustment variances, and former municipal by-laws stay outside this model, as the Text and Rules layers state.

## Reproduction

Open the office consolidation chapter pages from the Zoning By-law 569-2013 homepage on toronto.ca and confirm the version line ("Version Date: July 31, 2024, including City-wide Amendments up to April 30, 2026") before using any locator. The Chapter 40 fingerprint in the Text file pins the chapter page used for the angular plane locators; pin any other chapter page the same way before using its numbers. Record the access date with any extraction.
