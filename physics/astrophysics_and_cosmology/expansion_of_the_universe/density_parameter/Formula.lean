module

public import Mathlib

@[expose] public section

namespace Phybook.density_parameter

/-- Density parameter of the universe: `Omega = rho / rho_c`. `Omega`: density parameter; `rho`:
mass density of the universe (kg/m^3); `rho_c`: critical mass density (kg/m^3). -/
def formula (Ω ρ ρ_c : ℝ) : Prop :=
  Ω = ρ / ρ_c

end Phybook.density_parameter
