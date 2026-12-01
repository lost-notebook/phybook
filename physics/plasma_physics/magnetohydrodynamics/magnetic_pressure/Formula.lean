module

public import Mathlib

@[expose] public section

namespace Phybook.magnetic_pressure

/-- Magnetic pressure: `p_B = B**2 / (2 * mu_0)`. `p_B`: magnetic pressure (Pa); `B`: size of the
magnetic field (T); `mu_0`: permeability of empty space (T*m/A). -/
def formula (p_B B μ_0 : ℝ) : Prop :=
  p_B = B ^ 2 / (2 * μ_0)

end Phybook.magnetic_pressure
