# Chapter 363 permit decision checks

This limited decision model implements selected branches from [Rules](rules.md). Use the [Text](text.md) edition and determine municipal and provincial transition status before evaluating inputs. Determine the permit class and fee independently from Chapter 441. Unknown facts stay unresolved upstream. This model does not determine whether specific drawings or site conditions satisfy the Code.

- § 363-3.6. Check that a partial permit was issued and the proposed work falls within its approved plans. Acceptance of the original application allows submission of a partial application. It does not issue the permit.
- § 363-3.14. Evaluate the provincial baseline and four local triggers separately. At building completion, check whether one of the occupancy articles listed in clause (j) applies. Record whether notice goes to the Chief Building Official using the posted method. Keep actual inspection separate.
- Division C 1.3.3.1. Evaluate the general unfinished-building route only after determining that the general article applies. Confirm its applicable conditions, issuance and area covered. Refer the other branches to their provincial articles.

```lean
namespace Chapter363
inductive Stage
  | start | finishes | grading | completion | other

def extraNotice (stage : Stage) (listedOccupancyArticle : Bool) : Bool :=
  match stage with
  | .start | .finishes | .grading => true
  | .completion => listedOccupancyArticle
  | .other => false

def noticeDue (baseline : Bool) (stage : Stage) (listedArticle : Bool) : Bool :=
  baseline || extraNotice stage listedArticle

def noticeGiven (toOfficial postedMethod : Bool) : Bool :=
  toOfficial && postedMethod

def partialWork (issued coveredByPlans : Bool) : Bool :=
  issued && coveredByPlans

def generalOccupancy (applies ready issued coversArea : Bool) : Option Bool :=
  if applies then some (ready && issued && coversArea) else none
end Chapter363
```
