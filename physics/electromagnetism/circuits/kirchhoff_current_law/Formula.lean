module

public import Mathlib

@[expose] public section

namespace Phybook.kirchhoff_current_law

/-- The currents `i j` (A) into a junction add up to zero. Currents flowing out are negative. -/
def formula {n : ℕ} (i : Fin n → ℝ) : Prop :=
  ∑ j, i j = 0

end Phybook.kirchhoff_current_law
