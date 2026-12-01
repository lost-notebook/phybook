module

public import Mathlib
public import physics.fluid_dynamics.pressure.fluid_pressure.Formula
public import physics.classical_mechanics.statics.force_equilibrium.Formula

@[expose] public section

namespace Phybook.vessel_wall_tension

/-- Tension in a blood vessel wall (Laplace): `T_w = p * r`. `T_w`: tension around the wall for each
metre of vessel (N/m); `p`: pressure inside minus pressure outside (Pa); `r`: vessel radius (m). -/
def formula (T_w p r : ℝ) : Prop :=
  T_w = p * r

/-- Everything the result needs. -/
def assumptions (T_w p r L F_p : ℝ) : Prop :=
  0 < L ∧ 0 < r ∧ Phybook.fluid_pressure.formula p F_p (2 * r * L) ∧
    Phybook.force_equilibrium.formula ![F_p, -(T_w * L), -(T_w * L)]

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (T_w p r L F_p : ℝ),
    assumptions T_w p r L F_p → formula T_w p r

end Phybook.vessel_wall_tension
