module

public import Mathlib
public import physics.earth_and_environmental_physics.weather.coriolis_parameter.Formula

@[expose] public section

namespace Phybook.geostrophic_wind

/-- Geostrophic wind: `v_g = G_p / (rho * abs(f_c))`. `v_g`: wind speed (m/s); `G_p`: size of the
horizontal pressure gradient (Pa/m); `rho`: air density (kg/m^3); `f_c`: Coriolis parameter
(rad/s). -/
def formula (v_g G_p ρ f_c : ℝ) : Prop :=
  v_g = G_p / (ρ * |f_c|)

/-- Everything the result needs. -/
def assumptions (v_g G_p ρ f_c Ω φ a_c : ℝ) : Prop :=
  0 < ρ ∧ f_c ≠ 0 ∧ 0 ≤ v_g ∧ Phybook.coriolis_parameter.formula f_c Ω φ a_c v_g ∧ G_p / ρ = |a_c|

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (v_g G_p ρ f_c Ω φ a_c : ℝ),
    assumptions v_g G_p ρ f_c Ω φ a_c → formula v_g G_p ρ f_c

end Phybook.geostrophic_wind
