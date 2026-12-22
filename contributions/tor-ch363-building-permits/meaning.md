# Chapter 363 source correspondence and checked examples

The [Logic](logic.md) predicates are small tests of specific branches in the [Rules review](rules.md). The cases assume the main body of the pinned Chapter 363 consolidation and the Ontario Code version in the review. Append the Lean block below to the one in Logic and run Lean 4.23.0.

| Anchor | Positive and negative cases |
| --- | --- |
| § 363-3.6 | An issued partial permit covers only work within its approved plans. The same permit provides no authority for out-of-scope work. |
| § 363-3.14A and Division C 1.3.5.2.(1)(g), (j) | Substantial completion of site grading triggers a Toronto notice. Building completion triggers the additional clause (j) only for the listed occupancy articles. A provincial baseline duty remains independently sufficient. |
| § 363-3.14B | Notice to the Chief Building Official via a posted method meets the modeled recipient and channel criteria. A different channel fails this check. |
| Division C 1.3.3.1 | An applicable, ready, issued permit covering the proposed area passes. A pending application or a permit for another area fails. A specialized branch requires separate evaluation. |

```lean
open Chapter363
example : partialWork true true = true := by decide
example : partialWork true false = false := by decide
example : extraNotice .grading false = true := by decide
example : extraNotice .completion true = true := by decide
example : extraNotice .completion false = false := by decide
theorem baselineRetained (stage : Stage) (listed : Bool) :
    noticeDue true stage listed = true := by simp [noticeDue]
example : noticeGiven true true = true := by decide
example : noticeGiven true false = false := by decide
example : generalOccupancy true true true true = some true := by decide
example : generalOccupancy true true false true = some false := by decide
example : generalOccupancy true true true false = some false := by decide
example : generalOccupancy false true true true = none := by decide
```

The executable checks cover the listed predicates. Fee lookup, discretion, factual readiness, specialized occupancy routes and municipal and provincial transitions remain outside this model.
