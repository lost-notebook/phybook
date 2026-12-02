module

public import Mathlib

@[expose] public section

namespace Phybook.bouguer_slab_gravity

/-- Extra gravity from a flat slab of rock (Bouguer correction): `dg_B = 2 * pi * G * rho * h`.
`dg_B`: extra gravitational acceleration from the slab (m/s^2); `G`: gravitational constant
(m^3/(kg*s^2)); `rho`: average density of the rock (kg/m^3); `h`: thickness of the slab, such as
height above sea level (m). -/
def formula (dg_B G ρ h : ℝ) : Prop :=
  dg_B = 2 * Real.pi * G * ρ * h

end Phybook.bouguer_slab_gravity
