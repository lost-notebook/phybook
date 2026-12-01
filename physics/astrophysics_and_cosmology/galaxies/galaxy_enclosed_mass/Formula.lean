module

public import Mathlib
public import physics.astrophysics_and_cosmology.orbits.circular_orbit_speed.Formula

@[expose] public section

namespace Phybook.galaxy_enclosed_mass

/-- Galaxy mass from rotation speed: `M = v**2 * r / G`. `M`: mass inside radius r in this simple
model (kg); `v`: circular orbit speed (m/s); `r`: distance from the galaxy's centre (m); `G`:
gravitational constant (N*m^2/kg^2). -/
def formula (M v r G : ℝ) : Prop :=
  M = v ^ 2 * r / G

/-- Everything the result needs. -/
def assumptions (M v r G : ℝ) : Prop :=
  0 < G ∧ 0 < r ∧ 0 ≤ M ∧ Phybook.circular_orbit_speed.formula v G M r

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (M v r G : ℝ),
    assumptions M v r G → formula M v r G

end Phybook.galaxy_enclosed_mass
