module

public import Mathlib

@[expose] public section

namespace Phybook.s_wave_speed

/-- Speed of S waves (seismic shear waves): `v_S = sqrt(mu / rho)`. `v_S`: speed of S waves (m/s);
`mu`: shear modulus (Pa); `rho`: density (kg/m^3). -/
def formula (v_S μ ρ : ℝ) : Prop :=
  v_S = Real.sqrt (μ / ρ)

end Phybook.s_wave_speed
