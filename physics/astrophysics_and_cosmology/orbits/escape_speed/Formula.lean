module

public import Mathlib
public import physics.classical_mechanics.energy.kinetic_energy.Formula
public import physics.classical_mechanics.gravity.gravitational_potential_energy_general.Formula
public import physics.classical_mechanics.energy.mechanical_energy_conservation.Formula

@[expose] public section

namespace Phybook.escape_speed

/-- Escape speed: `v_e = sqrt(2 * G * M / r)`. `v_e`: lowest ideal escape speed (m/s); `G`:
gravitational constant (N*m^2/kg^2); `M`: mass being escaped (kg); `r`: starting distance from
its centre (m). -/
def formula (v_e G M r : ℝ) : Prop :=
  v_e = Real.sqrt (2 * G * M / r)

/-- Everything the result needs. -/
def assumptions (v_e G M r m K U : ℝ) : Prop :=
  0 < m ∧ 0 < r ∧ 0 ≤ v_e ∧ Phybook.kinetic_energy.formula K m v_e ∧
    Phybook.gravitational_potential_energy_general.formula U G M m r ∧
    Phybook.mechanical_energy_conservation.formula K U 0 0

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (v_e G M r m K U : ℝ),
    assumptions v_e G M r m K U → formula v_e G M r

end Phybook.escape_speed
