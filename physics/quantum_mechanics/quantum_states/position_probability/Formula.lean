module

public import Mathlib

@[expose] public section

namespace Phybook.position_probability

/-- The probability `P` of finding a particle between `x_1` and `x_2` (m) is the integral of the
squared size of its normalised wave function `ψ` (1/√m). -/
def formula (P : ℝ) (ψ : ℝ → ℂ) (x_1 x_2 : ℝ) : Prop :=
  P = ∫ x in x_1..x_2, ‖ψ x‖ ^ 2

end Phybook.position_probability
