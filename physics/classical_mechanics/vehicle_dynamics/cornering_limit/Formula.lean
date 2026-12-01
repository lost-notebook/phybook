module

public import Mathlib
public import physics.classical_mechanics.forces.weight.Formula
public import physics.classical_mechanics.friction.static_friction_limit.Formula
public import physics.classical_mechanics.dynamics.centripetal_force.Formula

@[expose] public section

namespace Phybook.cornering_limit

/-- Flat-road cornering limit: `v_max = sqrt(mu_s * g * r)`. `v_max`: highest ideal cornering speed
(m/s); `mu_s`: coefficient of static friction; `g`: strength of gravity (m/s^2); `r`: radius of
the turn (m). -/
def formula (v_max μ_s g r : ℝ) : Prop :=
  v_max = Real.sqrt (μ_s * g * r)

/-- Everything the result needs. -/
def assumptions (v_max μ_s g r m W F : ℝ) : Prop :=
  0 < m ∧ 0 < r ∧ 0 ≤ v_max ∧ Phybook.weight.formula W m g ∧ Phybook.static_friction_limit.formula F μ_s W ∧
    Phybook.centripetal_force.formula F m v_max r

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (v_max μ_s g r m W F : ℝ),
    assumptions v_max μ_s g r m W F → formula v_max μ_s g r

end Phybook.cornering_limit
