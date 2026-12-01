module

public import Mathlib

@[expose] public section

namespace Phybook.moist_lapse_rate

/-- Cooling rate of rising saturated air: `Gam_m = (g / c_p) * (1 + L * q_s / (R_d * T)) / (1 +
gam)`. `Gam_m`: temperature drop for each metre of height (K/m); `g`: gravitational acceleration
(m/s^2); `c_p`: specific heat of air at constant pressure (J/(kg*K)); `L`: latent heat of
vaporisation (J/kg); `q_s`: water vapour mixing ratio when saturated; `R_d`: specific gas
constant of air (J/(kg*K)); `T`: absolute temperature (K); `gam`: L / c_p times the change in
q_s per kelvin at constant pressure. -/
def formula (Γ_m g c_p L q_s R_d T γ : ℝ) : Prop :=
  Γ_m = g / c_p * (1 + L * q_s / (R_d * T)) / (1 + γ)

/-- Everything the result needs. -/
def assumptions (Γ_m g c_p L q_s R_d T γ dT_dz dq_dz : ℝ) : Prop :=
  0 < c_p ∧ 0 < R_d ∧ 0 < T ∧ 0 ≤ γ ∧ Γ_m = -dT_dz ∧
    dT_dz + g / c_p = -(L / c_p * dq_dz) ∧
    L / c_p * dq_dz = γ * dT_dz + g * (L * q_s) / (R_d * c_p * T)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (Γ_m g c_p L q_s R_d T γ dT_dz dq_dz : ℝ),
    assumptions Γ_m g c_p L q_s R_d T γ dT_dz dq_dz → formula Γ_m g c_p L q_s R_d T γ

end Phybook.moist_lapse_rate
