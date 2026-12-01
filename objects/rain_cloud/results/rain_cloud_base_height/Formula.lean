module

public import Mathlib
public import physics.earth_and_environmental_physics.atmosphere.dry_lapse_rate.Formula

@[expose] public section

namespace Phybook.rain_cloud_base_height

/-- Rain cloud: height of the cloud base: `h = (T_0 - T_b) / Gam`. `h`: height from the starting
point to the cloud base (m); `T_0`: starting air temperature (K); `T_b`: temperature when the
rising air reaches saturation (K); `Gam`: temperature drop for each metre the air rises (K/m). -/
def formula (h T_0 T_b Γ : ℝ) : Prop :=
  h = (T_0 - T_b) / Γ

/-- Everything the result needs. -/
def assumptions (h T_0 T_b Γ g c_p : ℝ) : Prop :=
  0 < g ∧ 0 < c_p ∧ Phybook.dry_lapse_rate.formula Γ g c_p ∧ T_b = T_0 - Γ * h

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (h T_0 T_b Γ g c_p : ℝ),
    assumptions h T_0 T_b Γ g c_p → formula h T_0 T_b Γ

end Phybook.rain_cloud_base_height
