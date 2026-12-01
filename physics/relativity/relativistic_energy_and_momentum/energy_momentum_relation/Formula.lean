module

public import Mathlib
public import physics.relativity.spacetime.lorentz_factor.Formula
public import physics.relativity.relativistic_energy_and_momentum.relativistic_momentum.Formula
public import physics.relativity.relativistic_energy_and_momentum.relativistic_energy.Formula

@[expose] public section

namespace Phybook.energy_momentum_relation

/-- Energy–momentum relation: `E**2 = (p * c_0)**2 + (m * c_0**2)**2`. `E`: total energy (J); `p`:
momentum (kg*m/s); `c_0`: speed of light in empty space (m/s); `m`: rest mass (kg). -/
def formula (E p c_0 m : ℝ) : Prop :=
  E ^ 2 = (p * c_0) ^ 2 + (m * c_0 ^ 2) ^ 2

/-- Everything the result needs. -/
def assumptions (E p c_0 m γ v : ℝ) : Prop :=
  0 < c_0 ∧ 0 ≤ v ∧ v < c_0 ∧ Phybook.lorentz_factor.formula γ v c_0 ∧
    Phybook.relativistic_momentum.formula p γ m v ∧ Phybook.relativistic_energy.formula E γ m c_0

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (E p c_0 m γ v : ℝ),
    assumptions E p c_0 m γ v → formula E p c_0 m

end Phybook.energy_momentum_relation
