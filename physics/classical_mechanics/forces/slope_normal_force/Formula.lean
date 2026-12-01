module

public import Mathlib
public import physics.classical_mechanics.dynamics.newton_second_law.Formula
public import physics.classical_mechanics.forces.weight_on_slope.Formula

@[expose] public section

namespace Phybook.slope_normal_force

/-- Normal force on a slope: `N = W * cos(theta)`. `N`: push from the slope (N); `W`: size of the
weight (N); `theta`: slope angle from horizontal (rad). -/
def formula (N W θ : ℝ) : Prop :=
  N = W * Real.cos θ

/-- Everything the result needs. -/
def assumptions (N W θ W_par W_perp m a : ℝ) : Prop :=
  0 < m ∧ a = 0 ∧ 0 ≤ N ∧ Phybook.weight_on_slope.formula W_par W_perp W θ ∧
    Phybook.newton_second_law.formula (N - W_perp) m a

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (N W θ W_par W_perp m a : ℝ),
    assumptions N W θ W_par W_perp m a → formula N W θ

end Phybook.slope_normal_force
