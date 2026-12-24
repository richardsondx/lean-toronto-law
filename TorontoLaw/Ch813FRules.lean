-- Toronto Municipal Code §813-12 F, edition and assumptions in docs/813-12f.json.
-- Each valid whole-mm reading belongs to one stem. No rounding or summing.
namespace TorontoLaw.Ch813F
def Applies (prior : Bool) (stems : List Nat) : Prop :=
  prior = false ∧ ∃ mm ∈ stems, 300 ≤ mm
end TorontoLaw.Ch813F
