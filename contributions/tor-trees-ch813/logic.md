# Toronto Municipal Code · Chapter 813 · Trees — Logic lift

This lift turns the Rules review for this block (`rules.md`) into a decision procedure: an ordered evaluation that returns one finding per check, never a single pass for a tree. It follows the [Text](text.md) edition (City Clerk's English consolidation of Chapter 813 dated September 1, 2026) and the Rules review's second pinned source, the City's Tree Protection Policy and Specifications for Construction Near Trees (January 2025 edition), which supplies the tree protection zone sizes by reference from § 813-11. Implementation conformance and Lean execution remain pending. This record indexes and describes the provisions only. It reproduces no chapter text and no table values: zone distances enter as caller-supplied facts resolved against the pinned policy, never as numbers stated here.

[Claim #2085](https://github.com/richardsondx/lean-canadian-law/issues/2085) · Registered block `tor-trees-ch813`

Reviewer status, stated plainly: Richardson (product owner) waived the separate independent reviewer requirement on Dec 23, 2026. Steward (separate model check) is the reviewer. No independent human approval is asserted.

## Evaluation order

1. Fix the route first: the tree's location class (City street, private, boundary, neighbour) selects Article II for trees on City streets or Article III for private trees, and the route is recorded with every later finding. The two routes are never merged. A tree whose location class is not established stays unresolved at this step and no later step runs for it. Boundary and neighbour trees stay on the private route for the permit checks and carry their own notice steps at step 7.
2. Protection check, per route. Article II: a street tree is protected at any size; the Article III diameter threshold never applies to it, and applying it is a defect. Article III: two separate routes to protection, evaluated independently: the trunk diameter at the chapter's threshold, measured at 1.4 metres above the ground (per stem for a multi-stem tree), or the tree was planted as a condition of a permit, approval or order, which protects it at any size. Failing the size check does not end the inquiry. A tree protected by neither route returns not protected: no permit route runs for it and no zone lookup is performed.
3. Exception check, Article III only: before the permit route is applied, check § 813-13. An exception is checked and recorded, never assumed, and the exception relied on is named in the result. Where an exception applies, the finding is that no permit is required under this chapter for that tree. For a street tree this step returns not applicable.
4. Permit-type split: where a permit is required, the destroy route and the injure route are separate procedures from this step onward. A result records which type it belongs to; the two are never substituted for each other at any later step.
5. Application path, in order, for the route and type taken. Application completeness first: presence or absence of each required item (arborist report, protection or replanting plan, and the site material the chapter and policy call for); fee amounts are not part of this procedure. Then review against the route's criteria (Article II § 813-8; Article III §§ 813-14 to 813-16, including the deciding officer's powers and duties), then refusal or issuance. Under Article III, issuance for healthy trees with additional conditions and notice (§§ 813-18.1 to 813-18.2) is a separate route from ordinary issuance, and the result records which route produced the permit. Conditions attach per permit type only: § 813-20 conditions belong to destroy permits, § 813-21 conditions belong to injure permits, and neither set is read across to the other.
6. Zone lookup, for any tree that stays (the injure route, and any work near a protected tree). This is a lookup in Table 1 of the pinned policy, run as its own sub-procedure, in this order: select the row by trunk diameter band (diameter at 1.4 metres); select the column (City-owned and private, or ravine and natural feature); in the ravine column, take the greater of the table distance and the dripline; measure from the outside edge of the tree base; above the largest band, grow the distance in proportion to trunk diameter instead of capping it at the band's distance. The table states minimums: a result that reports the minimum as the settled zone, without recording that Urban Forestry may require a larger zone, is incomplete. Then the entry check: the proposed work, including access routes and material storage, is checked against the zone, not only the building footprint; entry on any of them puts the work on the injury route. Where the full zone cannot be kept, the route is an injury permit with adjusted protection measures under the policy; silently shrinking the zone is a defect, not a finding.
7. Post-decision steps, always run and always recorded separately from the permit decision: notice (§ 813-19); for a boundary tree, the boundary notice and co-owner consent step (§ 813-19.1) — a boundary tree decision without it is incomplete, and a permit neither decides ownership nor authorizes entry on a neighbour's land; appeal status (§§ 813-22 to 813-24) — a decision with a live appeal is recorded as not final; and the Article IV enforcement route (§§ 813-25 to 813-29: inspection and entry, remedial action, orders to comply, offences, penalties), which is a separate procedure whose result no permit finding supplies evidence for.

A finding is one of: satisfied, not satisfied, incomplete (a required input or step is missing), or not applicable (the step does not reach this tree). No step's finding supplies evidence for another step. In particular, a permit decision does not establish zone compliance during construction, and a zone calculation does not settle whether a permit was required.

## Executable predicates

The following Lean 4 definitions cover selected branches only: the routing decisions above, not the chapter's numbers themselves, which enter as caller-supplied facts. Callers supply the location class, the diameter and condition facts, the exception fact, the zone distances resolved from the pinned policy, and the appeal fact.

```lean
namespace TorontoTrees

/-- The route is fixed by the tree's location class before any other
    check runs. Boundary and neighbour trees take the private route for
    the permit checks and carry their own notice steps later. -/
inductive Route
  | street
  | private

inductive LocationClass
  | cityStreet
  | privateLot
  | boundary
  | neighbour

def route (loc : LocationClass) : Route :=
  match loc with
  | .cityStreet => .street
  | .privateLot => .private
  | .boundary => .private
  | .neighbour => .private

/-- A private tree is protected by either of two separate routes: the
    diameter threshold, or having been planted as a condition of a
    permit, approval or order. Failing the size check does not end the
    inquiry. This models § 813-12's protection routes only; it says
    nothing about street trees, which are protected at any size. -/
def protectedPrivate (atThreshold plantedByCondition : Bool) : Bool :=
  atThreshold || plantedByCondition

/-- A permit is required only for a protected tree with no § 813-13
    exception. The exception is a caller-supplied fact, checked and
    recorded upstream; this models the gate, not the exception list. -/
def permitRequired (protected exceptionApplies : Bool) : Bool :=
  protected && !exceptionApplies

/-- In the ravine column of the policy's Table 1, the zone is the
    greater of the table distance and the dripline. In the other column
    the dripline plays no part. Distances are caller-supplied facts
    resolved against the pinned policy; no table value appears here. -/
def zoneDistance (ravine : Bool) (tableDist dripline : Nat) : Nat :=
  if ravine then max tableDist dripline else tableDist

/-- A decision is reportable as final only when no appeal is live.
    This models the reporting rule at §§ 813-22 to 813-24 only. -/
def finalReportable (appealLive : Bool) : Bool :=
  !appealLive

end TorontoTrees
```

Here `route` models step 1's route selection only. `protectedPrivate` models step 2's two Article III protection routes only; it is never applied to a street tree. `permitRequired` models step 3's gate only. `zoneDistance` models step 6's ravine comparison only; band selection, column selection, the measurement point, and the proportional growth above the largest band are specified in prose above and in the Rules review, and stay unmodelled here. `finalReportable` models step 7's appeal reporting rule only.

## Limits

- The predicates model five routing branches: route selection, the two protection routes, the exception gate, the ravine zone comparison, and the appeal reporting rule. The application path, the issuance routes, the conditions sets, the zone band and column selection, and the enforcement route are specified in prose above and in the Rules review, and stay unmodelled here.
- The chapter's diameter threshold and the policy's zone distances enter this procedure as facts resolved against the pinned sources. Transcription of any chapter text or policy table value is outside this file.
- Location class, diameter, planting history, exception status, and appeal status are input facts, established upstream from the site facts and the pinned consolidation. This procedure consumes them; it does not prove them.
- Ravine and natural feature trees sit under Chapter 658 as their own regime. The ravine column in step 6 sizes a zone; it does not settle a Chapter 658 question, and a result for a lot inside a designated ravine area is incomplete without that boundary check. Park trees route to Chapter 608, Article VII, not to Article II of this chapter.
- This block's layers are the review records in richardsondx/lean-toronto-law (`contributions/tor-trees-ch813/text.md`, `rules.md`, and this file), following the Chapter 363 pattern in that repo. The earlier Chapter 813 pilot (block `tor-813-12f`) keeps its own files under TorontoLaw/Ch813F in the central repo; the two tracks are separate.
- This procedure returns findings per check. It does not issue a permit decision, and a satisfied finding on one check is not evidence about any other check or about the tree as a whole.

## Reproduction

Download the Chapter 813 consolidation from the Municipal Code index on toronto.ca and run `shasum -a 256 1184_813.pdf`; the hash must match the Text file (`44a50d169bf9d80dcc8f809e7383e8f6c31f4e5fd590b696c512df99aac95ae1`). Download the Tree Protection Policy and Specifications for Construction Near Trees from toronto.ca and run `shasum -a 256` on it; the hash must match the Rules review (`2456423c78910f57d25d1170a3a6424fe0e916972cd22fee91689e11257296d4`), and the cover must read January 2025. Read Table 1 in section 2 of the policy for any zone value; this record states the lookup's structure and behaviour only. Record the access date with any extraction.
