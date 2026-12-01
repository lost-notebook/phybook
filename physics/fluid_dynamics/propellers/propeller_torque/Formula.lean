module

public import Mathlib

@[expose] public section

namespace Phybook.propeller_torque

/-- Propeller torque: `Q = C_Q * rho * n**2 * D**5`. `Q`: size of the air's resisting torque (N*m);
`C_Q`: measured torque coefficient; `rho`: air density (kg/m^3); `n`: spin speed, in turns per
second (rev/s); `D`: propeller diameter (m). -/
def formula (Q C_Q ρ n D : ℝ) : Prop :=
  Q = C_Q * ρ * n ^ 2 * D ^ 5

end Phybook.propeller_torque
