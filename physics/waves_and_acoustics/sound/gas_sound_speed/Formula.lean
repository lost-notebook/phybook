module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.gases.ideal_gas_law.Formula
public import physics.fluid_dynamics.pressure.mass_density.Formula

@[expose] public section

namespace Phybook.gas_sound_speed

/-- Speed of sound in a gas: `c = sqrt(gamma * R * T / M)`. `c`: speed of sound (m/s); `gamma`:
ratio of specific heats; `R`: gas constant (J/(mol*K)); `T`: absolute temperature (K); `M`: mass
of one mole (kg/mol). -/
def formula (c γ R T M : ℝ) : Prop :=
  c = Real.sqrt (γ * R * T / M)

/-- Everything the result needs. -/
def assumptions (c γ R T M p V n ρ m : ℝ) : Prop :=
  0 < n ∧ 0 < V ∧ 0 < M ∧ 0 ≤ c ∧ m = n * M ∧ c ^ 2 = γ * p / ρ ∧
    Phybook.ideal_gas_law.formula p V n R T ∧ Phybook.mass_density.formula ρ m V

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (c γ R T M p V n ρ m : ℝ),
    assumptions c γ R T M p V n ρ m → formula c γ R T M

end Phybook.gas_sound_speed
