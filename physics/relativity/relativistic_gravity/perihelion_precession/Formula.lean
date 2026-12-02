module

public import Mathlib

@[expose] public section

namespace Phybook.perihelion_precession

/-- Turning of an orbit from general relativity: `dphi_dt = 6 * pi * G * M / (a * (1 - e**2) * P *
c_0**2)`. `dphi_dt`: rate at which the orbit's closest point turns (rad/s); `G`: gravitational
constant (m^3/(kg*s^2)); `M`: mass of the central body (kg); `a`: semi-major axis of the orbit
(m); `e`: eccentricity of the orbit; `P`: time for one orbit (s); `c_0`: speed of light in empty
space (m/s). -/
def formula (dφ_dt G M a e P c_0 : ℝ) : Prop :=
  dφ_dt = 6 * Real.pi * G * M / (a * (1 - e ^ 2) * P * c_0 ^ 2)

end Phybook.perihelion_precession
