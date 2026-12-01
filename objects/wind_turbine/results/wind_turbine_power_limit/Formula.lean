module

public import Mathlib
public import physics.earth_and_environmental_physics.renewable_energy.wind_power.Formula
public import physics.earth_and_environmental_physics.renewable_energy.betz_limit.Formula

@[expose] public section

namespace Phybook.wind_turbine_power_limit

/-- Wind turbine: ideal power limit: `P <= 8 * rho * A * v**3 / 27`. `P`: power taken from the wind
(W); `rho`: air density (kg/m^3); `A`: area swept by the blades (m^2); `v`: wind speed (m/s). -/
def formula (P ρ A v : ℝ) : Prop :=
  P ≤ 8 * ρ * A * v ^ 3 / 27

/-- Everything the result needs. -/
def assumptions (P ρ A v P_w C_P : ℝ) : Prop :=
  0 < P_w ∧ Phybook.wind_power.formula P_w ρ A v ∧ Phybook.betz_limit.formula C_P ∧ P = C_P * P_w

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (P ρ A v P_w C_P : ℝ),
    assumptions P ρ A v P_w C_P → formula P ρ A v

end Phybook.wind_turbine_power_limit
