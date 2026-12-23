# Toronto Municipal Code · Chapter 813 · Trees — Meaning

This file states what the [Logic](logic.md) predicates establish, and what they do not. The predicates are small tests of the routing branches in the [Rules review](rules.md), against the [Text](text.md) edition (City Clerk's English consolidation of Chapter 813 dated September 1, 2026) and the Tree Protection Policy pinned in the Rules review (January 2025 edition). Append the Lean block below to the one in Logic and run Lean 4.23.0. This record indexes and describes the provisions only. It reproduces no chapter text and no table values. Every case below is a routing case: it exercises which check runs and whether a result may be reported as final, and it asserts no number from the chapter or the policy.

[Claim #2124] · Registered block `tor-trees-ch813`

Reviewer status, stated plainly: Richardson (product owner) waived the separate independent reviewer requirement on Dec 23, 2026. Steward (separate model check) is the reviewer. No independent human approval is asserted.

## Paired observations

| Logic branch | Positive and negative cases | Expected distinction |
| --- | --- | --- |
| Route selection (Logic step 1) | A tree on a City street. A tree on a private lot. A boundary tree on the line between two lots. | The first takes the Article II route. The second takes the Article III route. The third takes the Article III route for the permit checks and carries the boundary notice step with it; it is never routed as a street tree. |
| Protection routes (Logic step 2) | A private tree at the diameter threshold, not planted under any condition. A private tree below the threshold, planted as a condition of a development approval. A private tree below the threshold, not planted under any condition. | The first is protected by size. The second is protected by condition, and the permit route runs for it even though the size check failed. The third is not protected: no permit route runs and no zone lookup is performed. |
| Exception gate (Logic step 3) | A protected private tree with no § 813-13 exception. The same tree with an exception that applies. | A permit is required for the first. For the second, no permit is required, and the exception relied on is named in the result. An exception is never assumed; it is a recorded input. |
| Ravine zone comparison (Logic step 6) | A tree in a designated ravine area, table distance and dripline supplied as facts. The same tree outside a ravine area, same supplied distances. | In the ravine case the zone is the greater of the two distances. Outside it, the table distance alone is the zone and the dripline plays no part. Neither case states a distance; the distances are supplied facts, not values read here. |
| Appeal reporting (Logic step 7) | A permit decision with no appeal live. The same decision under a live appeal. | Only the first may be reported as final. The second is recorded as not final, whatever the decision itself was. |

```lean
open TorontoTrees
example : route LocationClass.cityStreet = Route.street := by decide
example : route LocationClass.privateLot = Route.private := by decide
example : route LocationClass.boundary = Route.private := by decide
example : protectedPrivate true false = true := by decide
example : protectedPrivate false true = true := by decide
example : protectedPrivate false false = false := by decide
example : permitRequired true false = true := by decide
example : permitRequired true true = false := by decide
example : permitRequired false false = false := by decide
example : zoneDistance true 6 8 = 8 := by decide
example : zoneDistance true 8 6 = 8 := by decide
example : zoneDistance false 6 8 = 6 := by decide
example : finalReportable false = true := by decide
example : finalReportable true = false := by decide
```

The zone examples use small whole numbers as supplied test inputs, to exercise the greater-of comparison and the column gate. They are not distances from the policy's Table 1, and no reading of them as zone sizes is supported.

## What this establishes, and what it does not

- The executable checks cover the five modelled routing branches only: route selection, the two protection routes, the exception gate, the ravine zone comparison, and the appeal reporting rule. They establish that an implementation routes trees to the right checks and reports results at the right strength.
- They establish nothing about any provision's content: the diameter threshold, the exception list, the application and issuance paths, the conditions sets, and every zone distance stay in the pinned chapter and policy, unchecked here. No tree is found protected or unprotected, and no lot compliant or non-compliant, by these examples on real facts.
- Location class, diameter, planting history, exception status, zone distances, and appeal status enter as facts resolved upstream against the site facts and the pinned sources. A wrong input fact produces a correctly routed, wrong finding; this layer does not catch that.
- The zone band and column selection, the measurement point, the proportional growth above the largest band, and the rule that table distances are minimums are specified in the Logic and Rules layers in prose and stay unmodelled here.
- Ravine and natural feature questions under Chapter 658, park trees under Chapter 608, and permit fees under Chapter 441 stay outside this model, as the Text and Rules layers state.

## Reproduction

Download the Chapter 813 consolidation from the Municipal Code index on toronto.ca and run `shasum -a 256 1184_813.pdf`; the hash must match the Text file (`44a50d169bf9d80dcc8f809e7383e8f6c31f4e5fd590b696c512df99aac95ae1`). Download the Tree Protection Policy and Specifications for Construction Near Trees from toronto.ca and run `shasum -a 256` on it; the hash must match the Rules review (`2456423c78910f57d25d1170a3a6424fe0e916972cd22fee91689e11257296d4`), and the cover must read January 2025. Record the access date with any extraction.
