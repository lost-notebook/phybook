module

public import Mathlib

@[expose] public section

namespace Phybook.dry_lapse_rate

/-- Cooling of rising dry air: `Gam = g / c_p`. `Gam`: temperature drop for each metre the air rises
(K/m); `g`: strength of gravity (m/s^2); `c_p`: specific heat of air at constant pressure
(J/(kg*K)). -/
def formula (Γ g c_p : ℝ) : Prop :=
  Γ = g / c_p

/-- Everything the result needs. -/
def assumptions (Γ g c_p ρ dT_dz dp_dz : ℝ) : Prop :=
  0 < ρ ∧ 0 < c_p ∧ c_p * dT_dz = dp_dz / ρ ∧ dp_dz = -(ρ * g) ∧ Γ = -dT_dz

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (Γ g c_p ρ dT_dz dp_dz : ℝ),
    assumptions Γ g c_p ρ dT_dz dp_dz → formula Γ g c_p

end Phybook.dry_lapse_rate
