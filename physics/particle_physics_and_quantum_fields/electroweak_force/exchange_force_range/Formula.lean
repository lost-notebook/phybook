module

public import Mathlib
public import physics.relativity.relativistic_energy_and_momentum.relativistic_energy.Formula

@[expose] public section

namespace Phybook.exchange_force_range

/-- Estimated range of a force: `d = hbar / (m * c_0)`. `d`: estimated range (m); `hbar`: reduced
Planck constant (J*s); `m`: mass of the exchange particle (kg); `c_0`: speed of light in empty
space (m/s). -/
def formula (d ħ m c_0 : ℝ) : Prop :=
  d = ħ / (m * c_0)

/-- Everything the result needs. -/
def assumptions (d ħ m c_0 E Δt : ℝ) : Prop :=
  0 < m ∧ 0 < c_0 ∧ Phybook.relativistic_energy.formula E 1 m c_0 ∧ Δt = ħ / E ∧ d = c_0 * Δt

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (d ħ m c_0 E Δt : ℝ),
    assumptions d ħ m c_0 E Δt → formula d ħ m c_0

end Phybook.exchange_force_range
