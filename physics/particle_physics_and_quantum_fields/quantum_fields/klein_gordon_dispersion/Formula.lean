module

public import Mathlib
public import physics.relativity.relativistic_energy_and_momentum.energy_momentum_relation.Formula

@[expose] public section

namespace Phybook.klein_gordon_dispersion

/-- Klein–Gordon frequency of a free field: `omega**2 = (c_0 * k)**2 + (m * c_0**2 / hbar)**2`.
`omega`: angular frequency (rad/s); `c_0`: speed of light in empty space (m/s); `k`: wave number
(rad/m); `m`: rest mass (kg); `hbar`: reduced Planck constant (J*s). -/
def formula (ω c_0 k m ħ : ℝ) : Prop :=
  ω ^ 2 = (c_0 * k) ^ 2 + (m * c_0 ^ 2 / ħ) ^ 2

/-- Everything the result needs. -/
def assumptions (ω c_0 k m ħ E p : ℝ) : Prop :=
  0 < ħ ∧ E = ħ * ω ∧ p = ħ * k ∧ Phybook.energy_momentum_relation.formula E p c_0 m

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (ω c_0 k m ħ E p : ℝ),
    assumptions ω c_0 k m ħ E p → formula ω c_0 k m ħ

end Phybook.klein_gordon_dispersion
