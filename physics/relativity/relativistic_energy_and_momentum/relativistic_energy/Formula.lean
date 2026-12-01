module

public import Mathlib

@[expose] public section

namespace Phybook.relativistic_energy

/-- Relativistic energy: `E = gam * m * c_0**2`. `E`: total energy of a free particle (J); `gam`:
Lorentz factor; `m`: rest mass (kg); `c_0`: speed of light in empty space (m/s). -/
def formula (E γ m c_0 : ℝ) : Prop :=
  E = γ * m * c_0 ^ 2

end Phybook.relativistic_energy
