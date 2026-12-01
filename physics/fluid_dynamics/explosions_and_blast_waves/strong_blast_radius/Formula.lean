module

public import Mathlib

@[expose] public section

namespace Phybook.strong_blast_radius

/-- Radius of a strong blast wave (Sedov–Taylor): `R = S * (E * t**2 / rho_0)**(1/5)`. `R`: blast
wave radius (m); `S`: number for the gas, from the full solution; `E`: energy released (J); `t`:
time since the release (s); `rho_0`: gas density before the blast wave arrives (kg/m^3). -/
def formula (R S E t ρ_0 : ℝ) : Prop :=
  R = S * (E * t ^ 2 / ρ_0) ^ ((1 : ℝ) / 5)

end Phybook.strong_blast_radius
