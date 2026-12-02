module

public import Mathlib

@[expose] public section

namespace Phybook.geomagnetic_dipole_field

/-- Field of a central dipole: `B_r = mu_0 * m * 2 * cos(theta) / (4 * pi * r**3); B_theta = mu_0 *
m * sin(theta) / (4 * pi * r**3)`. `B_r`: part pointing straight out from the centre (T);
`B_θ`: part along the surface in the direction of increasing `θ` (T); `μ_0`: permeability of empty
space (T*m/A); `m`: size of the dipole moment (A*m^2); `θ`: angle from the end of the axis that the
moment points to, which for Earth is near the geographic South Pole (rad); `r`: distance from the
centre (m). -/
def formula (B_r B_θ μ_0 m θ r : ℝ) : Prop :=
  B_r = μ_0 * m * 2 * Real.cos θ / (4 * Real.pi * r ^ 3) ∧
    B_θ = μ_0 * m * Real.sin θ / (4 * Real.pi * r ^ 3)

end Phybook.geomagnetic_dipole_field
