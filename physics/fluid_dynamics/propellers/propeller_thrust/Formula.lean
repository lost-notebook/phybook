module

public import Mathlib

@[expose] public section

namespace Phybook.propeller_thrust

/-- Propeller thrust: `T = C_T * rho * n**2 * D**4`. `T`: thrust (N); `C_T`: measured thrust
coefficient; `rho`: air density (kg/m^3); `n`: spin speed, in turns per second (rev/s); `D`:
propeller diameter (m). -/
def formula (T C_T ρ n D : ℝ) : Prop :=
  T = C_T * ρ * n ^ 2 * D ^ 4

end Phybook.propeller_thrust
