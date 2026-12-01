module

public import Mathlib
public import physics.classical_mechanics.statics.force_equilibrium.Formula
public import physics.classical_mechanics.statics.torque_equilibrium.Formula

@[expose] public section

namespace Phybook.ladder_friction

/-- Ladder: friction needed: `f = W / (2 * tan(theta))`. `f`: friction needed at the bottom (N);
`W`: weight of the ladder (N); `theta`: angle between the ladder and the ground (rad). -/
def formula (f W θ : ℝ) : Prop :=
  f = W / (2 * Real.tan θ)

/-- Everything the result needs. -/
def assumptions (f W θ L N_w : ℝ) : Prop :=
  0 < L ∧ 0 < Real.sin θ ∧ 0 < Real.cos θ ∧ Phybook.force_equilibrium.formula ![f, -N_w] ∧
    Phybook.torque_equilibrium.formula ![N_w * (L * Real.sin θ), -(W * (L / 2 * Real.cos θ))]

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (f W θ L N_w : ℝ),
    assumptions f W θ L N_w → formula f W θ

end Phybook.ladder_friction
