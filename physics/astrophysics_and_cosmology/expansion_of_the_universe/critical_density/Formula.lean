module

public import Mathlib

@[expose] public section

namespace Phybook.critical_density

/-- Critical density of the universe: `rho_c = 3 * H**2 / (8 * pi * G)`. `rho_c`: critical mass
density (kg/m^3); `H`: Hubble parameter (1/s); `G`: gravitational constant (m^3/(kg*s^2)). -/
def formula (ρ_c H G : ℝ) : Prop :=
  ρ_c = 3 * H ^ 2 / (8 * Real.pi * G)

end Phybook.critical_density
