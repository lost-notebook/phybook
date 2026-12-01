module

public import Mathlib
public import physics.statistical_mechanics.kinetic_theory.molecular_energy.Formula
public import physics.classical_mechanics.energy.kinetic_energy.Formula

@[expose] public section

namespace Phybook.rms_molecular_speed

/-- Root-mean-square speed of gas molecules: `v_rms = sqrt(3 * k_B * T / m)`. `v_rms`: square root
of the average squared speed (m/s); `k_B`: Boltzmann constant (J/K); `T`: absolute temperature
(K); `m`: mass of one molecule (kg). -/
def formula (v_rms k_B T m : ℝ) : Prop :=
  v_rms = Real.sqrt (3 * k_B * T / m)

/-- Everything the result needs. -/
def assumptions (v_rms k_B T m K_av : ℝ) : Prop :=
  0 < m ∧ 0 ≤ v_rms ∧ Phybook.molecular_energy.formula K_av k_B T ∧ Phybook.kinetic_energy.formula K_av m v_rms

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (v_rms k_B T m K_av : ℝ),
    assumptions v_rms k_B T m K_av → formula v_rms k_B T m

end Phybook.rms_molecular_speed
