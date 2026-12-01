module

public import Mathlib
public import physics.classical_mechanics.forces.weight_on_slope.Formula
public import physics.classical_mechanics.statics.torque_equilibrium.Formula

@[expose] public section

namespace Phybook.tipping_angle

/-- Angle where an object tips: `tan(theta) = b / h`. `theta`: slope angle where it is about to tip
(rad); `b`: distance along the slope from its centre of gravity to the lower edge (m); `h`:
height of its centre of gravity above the slope (m). -/
def formula (θ b h : ℝ) : Prop :=
  Real.tan θ = b / h

/-- Everything the result needs. -/
def assumptions (θ b h W W_par W_perp : ℝ) : Prop :=
  0 < W ∧ 0 < h ∧ 0 < Real.cos θ ∧ Phybook.weight_on_slope.formula W_par W_perp W θ ∧
    Phybook.torque_equilibrium.formula ![W_par * h, -(W_perp * b)]

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (θ b h W W_par W_perp : ℝ),
    assumptions θ b h W W_par W_perp → formula θ b h

end Phybook.tipping_angle
