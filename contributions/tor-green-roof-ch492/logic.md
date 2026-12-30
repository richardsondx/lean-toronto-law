# City of Toronto Municipal Code Chapter 492 · Green Roofs — Logic lift

This lift turns the historical Rules review for this block (`rules.md`) into an ordered decision procedure. It follows the City Clerk's November 9, 2017 consolidation indexed in [Text](text.md) and applies only to the period before the Province removed the City's authority on November 3, 2025 (Order in Council 1374/2025). Implementation conformance and Lean execution remain pending. This record indexes and describes the provisions; it reproduces no by-law text or coverage-table values.

The owner waiver of the separate independent reviewer requirement applies to this Toronto work. Steward review of this exact head is pending; no independent human approval is asserted.

## Evaluation order

1. **Set the legal time boundary first.** For a planning application received on or after November 3, 2025, return `outOfPeriod` for Chapter 492 and do not run its coverage, construction-standard, permit or relief checks. Route any current planning assessment to the applicable Toronto Green Standard version, which is a separate source and is not modelled here. For an earlier application, continue with the historical Chapter 492 route.
2. **Determine applicability before computing coverage.** Evaluate the construction-date and gross-floor-area gates in § 492-2 and each relevant § 492-5 exemption as separate checks. A missing construction date, area, or application-date fact is `incomplete`; it is not treated as false. If an exemption applies, name it and stop the coverage computation for that route.
3. **Choose exactly one coverage route.** The general route uses the § 492-2A chart band and the § 492-1 definition of available roof space. Keep tower-over-podium (§ 492-2B), industrial (§ 492-2C) and transit-line (§ 492-2D) routes separate. Do not use gross floor area as the coverage base, mix route-specific caps or alternatives, or run a second route as an implicit fallback. Preserve which chart band and inputs produced the result.
4. **Check the permit and application path independently of coverage.** A coverage exemption does not imply that voluntary construction is permit-free. Track §§ 492-4, 492-6 and 492-7 separately, and route a building permit through Chapter 363 where the Chapter 492 text says it is issued in conjunction with the building application. Record an application, fee classification and permit issuance as distinct findings.
5. **Evaluate the technical standard conjunctively.** Resolve the Ontario Building Code version applicable to the historical application, then evaluate each of the fourteen § 492-9 provisions independently. The standard passes only when all applicable provisions pass. One failed provision is a failed standard; missing evidence is incomplete. Do not average or trade one provision against another.
6. **Keep approval and area relief in separate routes.** Under § 492-10, approval follows conformance. Under § 492-11, a Chief Planner exemption or smaller-area variation addresses only the coverage amount and requires the corresponding cash-in-lieu route under § 492-12. It does not vary § 492-9. Record the approving official, area route and payment as separate facts; a shortfall relief route never supplies missing technical conformance.
7. **Record obligations after the decision.** Maintenance under § 492-3, the maintenance plan, and the offence and penalty provisions are not evidence that the original application or construction passed. Keep them as separate checks. A permit result does not establish later maintenance or enforcement facts.

A finding is `satisfied`, `not satisfied`, `incomplete`, `not applicable`, `out of period`, or `overridden` where the Rules record an applicable later legal instrument. Unknown inputs remain unresolved. No single pass on this procedure is a green-roof or building approval.

## Executable predicates

The following Lean-style definitions describe selected routing branches only. The chapter's percentages, table bands, cash rate and technical values stay in the pinned sources and are not transcribed here.

```lean
namespace TorontoGreenRoof

inductive PeriodRoute
  | historicalChapter492
  | outOfPeriod
  | incomplete

def periodRoute (applicationOnOrAfterRepeal factsComplete : Bool) : PeriodRoute :=
  if !factsComplete then .incomplete
  else if applicationOnOrAfterRepeal then .outOfPeriod
  else .historicalChapter492

inductive CoverageRoute
  | general
  | towerPodium
  | industrial
  | transitLine
  | unresolved

def routeCount (general towerPodium industrial transitLine : Bool) : Nat :=
  (if general then 1 else 0) + (if towerPodium then 1 else 0) +
    (if industrial then 1 else 0) + (if transitLine then 1 else 0)

def selectCoverageRoute (general towerPodium industrial transitLine : Bool) : CoverageRoute :=
  if routeCount general towerPodium industrial transitLine != 1 then .unresolved
  else if industrial then .industrial
  else if transitLine then .transitLine
  else if towerPodium then .towerPodium
  else .general

/-- All fourteen technical provisions remain separate evidence inputs. -/
def technicalStandardPasses (checks : List Bool) : Bool := checks.all id

/-- Area relief and payment do not bypass a technical-standard failure. -/
def reliefCanSupportPermit (areaRelief cashPaid technicalPass : Bool) : Bool :=
  areaRelief && cashPaid && technicalPass

end TorontoGreenRoof
```

`periodRoute` is a time boundary, not a present-day permit decision. `selectCoverageRoute` selects a single route and does not compute coverage. `technicalStandardPasses` requires every supplied provision check to pass. `reliefCanSupportPermit` makes explicit that area relief and payment cannot repair a technical-standard failure. The inputs are facts settled from the pinned source and application record; this layer does not prove those facts.

## Limits

- The predicates model four routing branches only. They do not transcribe the § 492-2 coverage chart, decide an exemption, calculate an area, or implement the fourteen technical provisions.
- The November 9, 2017 consolidation describes a historical regime. This block does not state a current green-roof requirement; the Toronto Green Standard is a separate live source.
- The applicable Ontario Building Code edition, construction date, floor area, available roof space, occupancy and planning-application date are upstream facts. A missing fact is unresolved, not a negative finding.
- A Chapter 492 result does not determine Chapter 363 permit classification, building-code compliance, site design, engineering sufficiency, or current Toronto Green Standard compliance.

## Reproduction

Verify the PDF fingerprint and the printed November 9, 2017 consolidation date using the [Text](text.md) reproduction instructions. Read §§ 492-1, 492-2 and 492-5 before selecting the coverage route; read §§ 492-8 to 492-12 for the standard and relief routes. Record the access date with any extraction and do not use the historical provisions as current law.
