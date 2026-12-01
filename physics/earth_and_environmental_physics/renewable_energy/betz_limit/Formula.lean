module

public import Mathlib
public import physics.classical_mechanics.energy.mechanical_power.Formula
public import physics.earth_and_environmental_physics.renewable_energy.wind_power.Formula

@[expose] public section

namespace Phybook.betz_limit

/-- Betz limit: `C_P <= 16 / 27`. `C_P`: fraction of the wind's power taken by the turbine. -/
def formula (C_P : ℝ) : Prop :=
  C_P ≤ 16 / 27

/-- Everything the result needs. -/
def assumptions (C_P ρ A v v_w v_d T P P_w x : ℝ) : Prop :=
  0 < ρ ∧ 0 < A ∧ 0 < v ∧ 0 ≤ x ∧ x ≤ 1 ∧ v_w = x * v ∧ v_d = (v + v_w) / 2 ∧
    T = ρ * A * v_d * (v - v_w) ∧ Phybook.mechanical_power.formula P T v_d ∧
    Phybook.wind_power.formula P_w ρ A v ∧ C_P = P / P_w

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (C_P ρ A v v_w v_d T P P_w x : ℝ),
    assumptions C_P ρ A v v_w v_d T P P_w x → formula C_P

end Phybook.betz_limit
