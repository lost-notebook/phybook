module

public import Mathlib

@[expose] public section

namespace Phybook.alfven_speed

/-- Alfvén speed: `v_A = B / sqrt(mu_0 * rho)`. `v_A`: Alfvén speed (m/s); `B`: size of the steady
magnetic field (T); `mu_0`: permeability of empty space (T*m/A); `rho`: plasma mass density
(kg/m^3). -/
def formula (v_A B μ_0 ρ : ℝ) : Prop :=
  v_A = B / Real.sqrt (μ_0 * ρ)

end Phybook.alfven_speed
