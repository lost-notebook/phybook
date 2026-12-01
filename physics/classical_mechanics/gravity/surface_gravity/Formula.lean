module

public import Mathlib
public import physics.classical_mechanics.forces.weight.Formula
public import physics.classical_mechanics.gravity.universal_gravitation.Formula

@[expose] public section

namespace Phybook.surface_gravity

/-- Strength of gravity from a sphere: `g = G * M / r**2`. `g`: strength of gravity (m/s^2); `G`:
gravitational constant (N*m^2/kg^2); `M`: mass of the planet (kg); `r`: distance from the
planet's centre (m). -/
def formula (g G M r : ℝ) : Prop :=
  g = G * M / r ^ 2

/-- Everything the result needs. -/
def assumptions (g G M r m W : ℝ) : Prop :=
  0 < m ∧ 0 < r ∧ Phybook.weight.formula W m g ∧ Phybook.universal_gravitation.formula W G M m r

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (g G M r m W : ℝ),
    assumptions g G M r m W → formula g G M r

end Phybook.surface_gravity
