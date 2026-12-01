module

public import Mathlib

@[expose] public section

namespace Phybook.mass_density

/-- Density: `rho = m / V`. `rho`: density (kg/m^3); `m`: mass (kg); `V`: volume (m^3). -/
def formula (ρ m V : ℝ) : Prop :=
  ρ = m / V

end Phybook.mass_density
