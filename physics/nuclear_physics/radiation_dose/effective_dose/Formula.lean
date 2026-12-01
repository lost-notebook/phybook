module

public import Mathlib

@[expose] public section

namespace Phybook.effective_dose

/-- The effective dose `E` (Sv) is the sum of each tissue weighting factor `w j` times the
equivalent dose `H j` (Sv) to that tissue. -/
def formula {n : ℕ} (E : ℝ) (w H : Fin n → ℝ) : Prop :=
  E = ∑ j, w j * H j

end Phybook.effective_dose
