-- Toronto Municipal Code, Chapter 813, Article III, § 813-12 F.
-- Meaning is limited to the source record in docs/813-12f.json:
-- if none of clauses A through E applies, a stem must measure at least
-- 300 mm. Inputs are settled facts; this file does not choose the prior
-- clause route or determine how a diameter is measured.
namespace TorontoLaw.Ch813FMeaning

/-- The meaning of clause F distinguishes a prior-clause stop from the
    two outcomes after clause F is reached. -/
inductive Finding
  | priorClauseApplies
  | noStemAtThreshold
  | clauseFApplies
  deriving DecidableEq, Repr

/-- Evaluate only the semantic threshold stated in § 813-12 F.
    Measurements are per stem and are supplied as whole millimetres;
    they are not summed or rounded here. -/
def interpret (priorClauseApplies : Bool) (stems : List Nat) : Finding :=
  if priorClauseApplies then .priorClauseApplies
  else if stems.any (fun mm => decide (300 ≤ mm)) then .clauseFApplies
  else .noStemAtThreshold

end TorontoLaw.Ch813FMeaning
