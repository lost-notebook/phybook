module

public import Mathlib

@[expose] public section

namespace Phybook.photon_sphere_radius

/-- Radius where light can orbit a black hole: `r_ph = 3 * G * M / c_0**2`. `r_ph`: radius of the
light orbit, from the centre (m); `G`: gravitational constant (m^3/(kg*s^2)); `M`: mass of the
black hole (kg); `c_0`: speed of light in empty space (m/s). -/
def formula (r_ph G M c_0 : ℝ) : Prop :=
  r_ph = 3 * G * M / c_0 ^ 2

end Phybook.photon_sphere_radius
