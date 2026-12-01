module

public import Mathlib

@[expose] public section

namespace Phybook.absorption_area

/-- The absorption area `A` (m²) is the sum of each absorption coefficient `a j` times its surface
area `S j` (m²). -/
def formula {n : ℕ} (A : ℝ) (a S : Fin n → ℝ) : Prop :=
  A = ∑ j, a j * S j

end Phybook.absorption_area
