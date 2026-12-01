module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.gases.ideal_gas_law.Formula
public import physics.statistical_mechanics.kinetic_theory.kinetic_gas_pressure.Formula

@[expose] public section

namespace Phybook.molecular_energy

/-- Molecular kinetic energy and temperature: `K_av = 3 * k_B * T / 2`. `K_av`: average
translational kinetic energy of one molecule (J); `k_B`: Boltzmann constant (J/K); `T`: absolute
temperature (K). -/
def formula (K_av k_B T : ℝ) : Prop :=
  K_av = 3 * k_B * T / 2

/-- Everything the result needs. -/
def assumptions (K_av k_B T p V N n R m v2 : ℝ) : Prop :=
  0 < N ∧ n * R = N * k_B ∧ K_av = m * v2 / 2 ∧
    Phybook.ideal_gas_law.formula p V n R T ∧ Phybook.kinetic_gas_pressure.formula p V N m v2

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (K_av k_B T p V N n R m v2 : ℝ),
    assumptions K_av k_B T p V N n R m v2 → formula K_av k_B T

end Phybook.molecular_energy
