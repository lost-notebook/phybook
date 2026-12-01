module

public import Mathlib
public import physics.classical_mechanics.forces.weight.Formula
public import physics.classical_mechanics.statics.force_equilibrium.Formula
public import physics.classical_mechanics.dynamics.centripetal_force.Formula

@[expose] public section

namespace Phybook.banked_turn

/-- Banked turn without friction: `tan(theta) = v**2 / (g * r)`. `theta`: bank angle (rad); `v`:
speed (m/s); `g`: strength of gravity (m/s^2); `r`: radius of the turn (m). -/
def formula (θ v g r : ℝ) : Prop :=
  Real.tan θ = v ^ 2 / (g * r)

/-- Everything the result needs. -/
def assumptions (θ v g r m W N F_c : ℝ) : Prop :=
  0 < m ∧ 0 < g ∧ 0 < r ∧ 0 < Real.cos θ ∧ Phybook.weight.formula W m g ∧
    Phybook.force_equilibrium.formula ![N * Real.cos θ, -W] ∧
    Phybook.centripetal_force.formula F_c m v r ∧ F_c = N * Real.sin θ

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (θ v g r m W N F_c : ℝ),
    assumptions θ v g r m W N F_c → formula θ v g r

end Phybook.banked_turn
