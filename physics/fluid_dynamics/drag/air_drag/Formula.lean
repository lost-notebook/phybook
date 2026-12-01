module

public import Mathlib

@[expose] public section

namespace Phybook.air_drag

/-- Air drag: `F_d = C_d * rho * A_b * v**2 / 2`. `F_d`: size of the air drag (N); `C_d`: measured
drag coefficient; `rho`: air density (kg/m^3); `A_b`: reference area used to measure C_d (m^2);
`v`: speed relative to the air (m/s). -/
def formula (F_d C_d ρ A_b v : ℝ) : Prop :=
  F_d = C_d * ρ * A_b * v ^ 2 / 2

end Phybook.air_drag
