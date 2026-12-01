module

public import Mathlib

@[expose] public section

namespace Phybook.magnetic_flux

/-- Magnetic flux: `Phi = B * A * cos(theta)`. `Phi`: magnetic flux (Wb); `B`: size of the magnetic
field (T); `A`: flat area (m^2); `theta`: angle between the field and a line straight out of the
area (rad). -/
def formula (Φ B A θ : ℝ) : Prop :=
  Φ = B * A * Real.cos θ

end Phybook.magnetic_flux
