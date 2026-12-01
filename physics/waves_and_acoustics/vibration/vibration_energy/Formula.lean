module

public import Mathlib
public import physics.classical_mechanics.energy.kinetic_energy.Formula
public import physics.classical_mechanics.energy.spring_potential_energy.Formula

@[expose] public section

namespace Phybook.vibration_energy

/-- Energy of a mass vibrating on a spring: `E = k * A**2 / 2`. `E`: total vibration energy (J);
`k`: spring constant (N/m); `A`: largest distance from the balance point (m). -/
def formula (E k A : ℝ) : Prop :=
  E = k * A ^ 2 / 2

/-- Everything the result needs. -/
def assumptions (E k A m K U : ℝ) : Prop :=
  Phybook.kinetic_energy.formula K m 0 ∧ Phybook.spring_potential_energy.formula U k A ∧ E = K + U

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (E k A m K U : ℝ),
    assumptions E k A m K U → formula E k A

end Phybook.vibration_energy
