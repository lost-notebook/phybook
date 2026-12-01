module

public import Mathlib

@[expose] public section

namespace Phybook.gaussian_plume

/-- Gaussian pollution plume without ground reflection: `c = (Q / (2 * pi * s_y * s_z * u)) *
exp(-y**2 / (2 * s_y**2)) * exp(-(z - H)**2 / (2 * s_z**2))`. `c`: average pollution
concentration (kg/m^3); `Q`: amount of pollution released each second (kg/s); `s_y`: sideways
spread at this distance downwind (m); `s_z`: vertical spread at this distance downwind (m); `u`:
average wind speed (m/s); `y`: sideways distance from the plume's centre (m); `z`: height above
the ground (m); `H`: effective release height (m). -/
def formula (c Q s_y s_z u y z H : ℝ) : Prop :=
  c = Q / (2 * Real.pi * s_y * s_z * u) * Real.exp (-y ^ 2 / (2 * s_y ^ 2)) *
    Real.exp (-(z - H) ^ 2 / (2 * s_z ^ 2))

end Phybook.gaussian_plume
