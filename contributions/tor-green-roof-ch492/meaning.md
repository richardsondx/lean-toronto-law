# City of Toronto Municipal Code Chapter 492 · Green Roofs — Meaning

This file states what the [Logic](logic.md) routing predicates mean and where their limits are. It applies to the historical Chapter 492 rules in the November 9, 2017 City Clerk consolidation indexed in [Text](text.md). The owner's separate-review waiver for Toronto work does not make this a legal opinion; Steward review of this exact head is pending, and no independent human approval is asserted.

## Paired observations

| Logic branch | Example pair | Meaning of the distinction |
| --- | --- | --- |
| Time boundary | A complete historical application before the November 3, 2025 authority removal; a complete application on or after that date | The first can be routed through the historical Chapter 492 checks. The second is out of period for this block and must use the applicable Toronto Green Standard source for a current assessment. The two regimes are not combined. |
| Route selection | Exactly one of general, tower/podium, industrial or transit-line routes is established; none or more than one route is asserted | One established route can be checked on its own inputs. Missing or contradictory route facts are unresolved; the procedure must not choose a convenient fallback. |
| Technical standard | All fourteen § 492-9 provision checks pass; one provision fails or is missing | The first supports a pass of the historical construction standard. A failed provision fails the standard; missing evidence makes the result incomplete. The provisions are not averaged. |
| Area relief | Coverage is reduced through the § 492-11 route and the applicable § 492-12 payment is recorded; the same relief is recorded but a § 492-9 provision fails | The first addresses the coverage shortfall only. The second remains a technical-standard failure; relief and payment do not authorize a non-conforming assembly. |

## What the predicates establish

- `periodRoute` selects the historical Chapter 492 regime only when the relevant date and required facts are known. It does not determine which current Toronto Green Standard version governs a later application.
- `selectCoverageRoute` rejects both missing and conflicting route facts. It identifies a path but does not compute the required area.
- `technicalStandardPasses` treats the provision checks conjunctively. The caller must supply fourteen independently supported checks; this predicate does not validate evidence or resolve the Ontario Building Code edition.
- `reliefCanSupportPermit` makes area relief and payment insufficient on their own. A technical-standard pass remains necessary for the selected historical route.

The predicates do not establish that a building, roof assembly, application or site complies. They do not supply the coverage percentages, floor-area bands, cash-in-lieu rate, construction details, engineering evidence or permit conditions. Those facts remain tied to the pinned chapter and the particular application.

## Interpretive boundaries

Chapter 492 was a historical municipal coverage and construction-standard regime; it is not presented here as current law. The Province's removal of the City's authority on November 3, 2025 is a temporal boundary for this block. New planning applications require the applicable Toronto Green Standard material, including its version and any application-date changes, as a separate source.

Coverage and construction are different questions. The chapter's coverage routes determine an area obligation for an eligible historical building. The § 492-9 construction standard evaluates the proposed roof assembly. An area variance or exemption with cash in lieu can address only the former. It cannot excuse a technical-standard failure, eliminate a separate building permit, or prove ongoing maintenance.

The Ontario Building Code reference is version-sensitive. The chapter's definition and its cited Code clauses do not identify a single edition for every application. The applicable version must be fixed from the application record before any code-based technical check is stated.

## Reproduction

Use the pinned consolidation and locators in [Text](text.md), and the individual expected behaviours in [Rules](rules.md). Keep the November 3, 2025 boundary and the distinction between the historical Chapter 492 route and current Toronto Green Standard checks explicit in any downstream use. Record the source access date with any extraction.
