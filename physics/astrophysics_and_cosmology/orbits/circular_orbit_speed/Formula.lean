module

public import Mathlib
public import physics.classical_mechanics.gravity.universal_gravitation.Formula
public import physics.classical_mechanics.dynamics.centripetal_force.Formula

@[expose] public section

namespace Phybook.circular_orbit_speed

/-- Circular orbit speed: `v_o = sqrt(G * M / r)`. `v_o`: orbital speed (m/s); `G`: gravitational
constant (N*m^2/kg^2); `M`: mass being orbited (kg); `r`: distance between centres (m). -/
def formula (v_o G M r : ℝ) : Prop :=
  v_o = Real.sqrt (G * M / r)

/-- Everything the result needs. -/
def assumptions (v_o G M r m F : ℝ) : Prop :=
  0 < m ∧ 0 < r ∧ 0 ≤ v_o ∧ Phybook.universal_gravitation.formula F G M m r ∧
    Phybook.centripetal_force.formula F m v_o r

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (v_o G M r m F : ℝ),
    assumptions v_o G M r m F → formula v_o G M r

end Phybook.circular_orbit_speed
