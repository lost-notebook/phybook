module

public import Mathlib
public import physics.classical_mechanics.forces.weight_on_slope.Formula
public import physics.classical_mechanics.forces.slope_normal_force.Formula
public import physics.classical_mechanics.friction.static_friction_limit.Formula
public import physics.classical_mechanics.dynamics.newton_second_law.Formula

@[expose] public section

namespace Phybook.sliding_angle

/-- Angle where sliding starts: `tan(theta) = mu_s`. `theta`: slope angle where the object is about
to slide (rad); `mu_s`: coefficient of static friction. -/
def formula (θ μ_s : ℝ) : Prop :=
  Real.tan θ = μ_s

/-- Everything the result needs. -/
def assumptions (θ μ_s W W_par W_perp N f m a : ℝ) : Prop :=
  0 < W ∧ 0 < m ∧ a = 0 ∧ 0 < Real.cos θ ∧
    Phybook.weight_on_slope.formula W_par W_perp W θ ∧
    Phybook.slope_normal_force.formula N W θ ∧
    Phybook.static_friction_limit.formula f μ_s N ∧
    Phybook.newton_second_law.formula (W_par - f) m a

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (θ μ_s W W_par W_perp N f m a : ℝ),
    assumptions θ μ_s W W_par W_perp N f m a → formula θ μ_s

end Phybook.sliding_angle
