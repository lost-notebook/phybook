module

public import Mathlib

@[expose] public section

namespace Phybook.weight_on_slope

/-- Weight on a slope: `W_par = W * sin(theta); W_perp = W * cos(theta)`. `W_par`: part of the
weight acting down the slope (N); `W_perp`: part of the weight pressing into the slope (N); `W`:
size of the weight (N); `theta`: slope angle from horizontal (rad). -/
def formula (W_par W_perp W θ : ℝ) : Prop :=
  W_par = W * Real.sin θ ∧ W_perp = W * Real.cos θ

end Phybook.weight_on_slope
