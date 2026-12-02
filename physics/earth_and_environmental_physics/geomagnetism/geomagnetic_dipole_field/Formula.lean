module

public import Mathlib

@[expose] public section

namespace Phybook.geomagnetic_dipole_field

/-- Magnetic field of a dipole, such as Earth's: `B_r = mu_0 * m * 2 * cos(theta) / (4 * pi * r**3);
B_theta = mu_0 * m * sin(theta) / (4 * pi * r**3)`. `B_r`: part of the field pointing straight
out from the centre (T); `B_theta`: part of the field along the surface, towards the equator
from the north end of the dipole (T); `mu_0`: permeability of empty space (T*m/A); `m`: size of
the dipole moment (A*m^2); `theta`: angle from the dipole's axis (magnetic colatitude) (rad);
`r`: distance from the centre (m). -/
def formula (B_r B_θ μ_0 m θ r : ℝ) : Prop :=
  B_r = μ_0 * m * 2 * Real.cos θ / (4 * Real.pi * r ^ 3) ∧
    B_θ = μ_0 * m * Real.sin θ / (4 * Real.pi * r ^ 3)

end Phybook.geomagnetic_dipole_field
