module

public import Mathlib

@[expose] public section

namespace Phybook.spinning_ball_lift

/-- Ideal lift of a spinning ball: `F_m = (4/3) * 4 * pi**2 * r**3 * n * rho * v`. `F_m`: size of
the ideal sideways force (N); `r`: ball radius (m); `n`: spin speed, in turns per second
(rev/s); `rho`: air density (kg/m^3); `v`: speed relative to the air (m/s). -/
def formula (F_m r n ρ v : ℝ) : Prop :=
  F_m = 4 / 3 * (4 * Real.pi ^ 2 * r ^ 3 * n * ρ * v)

end Phybook.spinning_ball_lift
