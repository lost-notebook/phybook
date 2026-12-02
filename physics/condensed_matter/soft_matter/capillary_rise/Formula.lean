module

public import Mathlib

@[expose] public section

namespace Phybook.capillary_rise

/-- Height a liquid climbs in a narrow tube: `h = 2 * gamma * cos(theta) / (rho * g * r)`. `h`:
height the liquid rises above the level outside (m); `gamma`: surface tension (N/m); `theta`:
contact angle between the liquid and the tube wall (rad); `rho`: density of the liquid (kg/m^3);
`g`: gravitational acceleration (m/s^2); `r`: inside radius of the tube (m). -/
def formula (h γ θ ρ g r : ℝ) : Prop :=
  h = 2 * γ * Real.cos θ / (ρ * g * r)

end Phybook.capillary_rise
