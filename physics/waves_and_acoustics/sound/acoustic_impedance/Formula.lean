module

public import Mathlib

@[expose] public section

namespace Phybook.acoustic_impedance

/-- Acoustic impedance: `Z = rho * c`. `Z`: characteristic acoustic impedance (Pa*s/m); `rho`:
density of the material (kg/m^3); `c`: speed of sound in the material (m/s). -/
def formula (Z ρ c : ℝ) : Prop :=
  Z = ρ * c

end Phybook.acoustic_impedance
