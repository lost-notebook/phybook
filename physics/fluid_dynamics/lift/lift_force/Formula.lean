module

public import Mathlib

@[expose] public section

namespace Phybook.lift_force

/-- Lift: `L = C_L * rho * S * v**2 / 2`. `L`: size of the lift (N); `C_L`: measured lift
coefficient; `rho`: air density (kg/m^3); `S`: reference area used to measure C_L (m^2); `v`:
speed relative to the air (m/s). -/
def formula (L C_L ρ S v : ℝ) : Prop :=
  L = C_L * ρ * S * v ^ 2 / 2

end Phybook.lift_force
