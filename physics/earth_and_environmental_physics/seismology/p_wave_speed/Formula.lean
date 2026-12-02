module

public import Mathlib

@[expose] public section

namespace Phybook.p_wave_speed

/-- Speed of P waves (seismic pressure waves): `v_P = sqrt((K + 4/3 * mu) / rho)`. `v_P`: speed of P
waves (m/s); `K`: bulk modulus (Pa); `mu`: shear modulus (Pa); `rho`: density (kg/m^3). -/
def formula (v_P K μ ρ : ℝ) : Prop :=
  v_P = Real.sqrt ((K + 4 / 3 * μ) / ρ)

end Phybook.p_wave_speed
