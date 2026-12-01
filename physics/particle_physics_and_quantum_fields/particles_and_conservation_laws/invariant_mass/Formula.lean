module

public import Mathlib

@[expose] public section

namespace Phybook.invariant_mass

/-- Invariant mass of several particles: `M_inv = sqrt(E_t**2 - (p_t * c_0)**2) / c_0**2`. `M_inv`:
invariant mass (kg); `E_t`: total energy of the particles (J); `p_t`: size of their total
momentum vector (kg*m/s); `c_0`: speed of light in empty space (m/s). -/
def formula (M_inv E_t p_t c_0 : ℝ) : Prop :=
  M_inv = Real.sqrt (E_t ^ 2 - (p_t * c_0) ^ 2) / c_0 ^ 2

end Phybook.invariant_mass
