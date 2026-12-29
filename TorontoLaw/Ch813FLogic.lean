/-
  Toronto Municipal Code, Chapter 813, Article III, § 813-12 F.
  Logic layer for block tor-813-12f.

  Pinned source: docs/813-12f.json (edition 2026-09-01, printed page 813-16,
  sha256 44a50d169bf9d80dcc8f809e7383e8f6c31f4e5fd590b696c512df99aac95ae1).
  Rules layer: TorontoLaw/Ch813FRules.lean, `TorontoLaw.Ch813F.Applies`.

  This file adds an evaluation procedure for clause F and proves that it
  agrees with the Rules predicate. Clause F is reached only after clauses A
  to E have been checked, so the procedure checks `prior` first. It then
  checks each stem reading against 30 cm on its own. Readings are never
  summed or rounded.

  Inputs and limits are those of docs/813-12f.json. `prior` and `stems` are
  facts settled upstream. This file does not decide clauses A to E, permits,
  exceptions, measurement method or stump substitutes.
-/
import TorontoLaw.Ch813FRules

namespace TorontoLaw.Ch813F

/-- The clause F threshold, 30 centimetres, in whole millimetres. -/
def thresholdMm : Nat := 300

/-- At least one reading reaches the threshold. Each reading is checked on
    its own. -/
def anyStemAtThreshold : List Nat → Bool
  | [] => false
  | mm :: rest => decide (thresholdMm ≤ mm) || anyStemAtThreshold rest

/-- The result of evaluating clause F, in evaluation order. -/
inductive Finding
  /-- One of clauses A to E applies, so clause F is not reached. -/
  | priorClauseApplies
  /-- Clause F is reached, and no stem reading is 300 mm or more. -/
  | noStemAtThreshold
  /-- Clause F is reached, and at least one stem reading is 300 mm or more. -/
  | applies
  deriving DecidableEq, Repr

/-- Evaluate clause F. Checks clauses A to E first, then the stem readings. -/
def evaluate (prior : Bool) (stems : List Nat) : Finding :=
  if prior then .priorClauseApplies
  else if anyStemAtThreshold stems then .applies
  else .noStemAtThreshold

theorem anyStemAtThreshold_iff (stems : List Nat) :
    anyStemAtThreshold stems = true ↔ ∃ mm ∈ stems, 300 ≤ mm := by
  induction stems with
  | nil => simp [anyStemAtThreshold]
  | cons a rest ih => simp [anyStemAtThreshold, thresholdMm, ih]

/-- The procedure returns `applies` exactly when the Rules predicate holds. -/
theorem evaluate_eq_applies_iff (prior : Bool) (stems : List Nat) :
    evaluate prior stems = .applies ↔ Applies prior stems := by
  unfold evaluate Applies
  cases prior <;> simp [← anyStemAtThreshold_iff]

/-- The Rules predicate is decidable through `evaluate`. -/
instance (prior : Bool) (stems : List Nat) : Decidable (Applies prior stems) :=
  decidable_of_iff _ (evaluate_eq_applies_iff prior stems)

/-- Where any of clauses A to E applies, clause F does not apply, whatever the
    readings. -/
theorem not_applies_of_prior (stems : List Nat) : ¬ Applies true stems := by
  simp [Applies]

/-- With no valid reading, clause F does not apply. -/
theorem not_applies_of_no_stems (prior : Bool) : ¬ Applies prior [] := by
  simp [Applies]

/-- Adding a reading never removes clause F. -/
theorem applies_cons (prior : Bool) (mm : Nat) (stems : List Nat)
    (h : Applies prior stems) : Applies prior (mm :: stems) := by
  obtain ⟨hp, x, hx, hle⟩ := h
  exact ⟨hp, x, List.mem_cons_of_mem mm hx, hle⟩

-- Boundary: exactly 30 cm is enough, 1 mm less is not.
example : evaluate false [300] = .applies := by decide
example : evaluate false [299] = .noStemAtThreshold := by decide
-- One stem at the threshold is enough on a multi-stem tree.
example : evaluate false [120, 310, 80] = .applies := by decide
-- Readings are not summed: two 200 mm stems do not reach 30 cm.
example : evaluate false [200, 200] = .noStemAtThreshold := by decide
-- Clauses A to E are checked first.
example : evaluate true [450] = .priorClauseApplies := by decide
example : evaluate false [] = .noStemAtThreshold := by decide
-- The decidability instance agrees with the Rules predicate.
example : Applies false [300] := by decide
example : ¬ Applies false [200, 200] := by decide

end TorontoLaw.Ch813F
