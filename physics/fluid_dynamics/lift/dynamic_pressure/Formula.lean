module

public import Mathlib

@[expose] public section

namespace Phybook.dynamic_pressure

/-- Dynamic pressure: `q = rho * v**2 / 2`. `q`: dynamic pressure (Pa); `rho`: air density (kg/m^3);
`v`: speed relative to the air (m/s). -/
def formula (q ρ v : ℝ) : Prop :=
  q = ρ * v ^ 2 / 2

end Phybook.dynamic_pressure
