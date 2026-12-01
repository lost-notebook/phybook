module

public import Mathlib
public import physics.statistical_mechanics.ensembles.boltzmann_ratio.Formula

@[expose] public section

namespace Phybook.two_level_energy

/-- Average energy of a two-level system: `U = eps_l / (exp(eps_l / (k_B * T)) + 1)`. `U`: average
energy (J); `eps_l`: energy of the upper state above the lower state (J); `k_B`: Boltzmann
constant (J/K); `T`: absolute temperature (K). -/
def formula (U ε k_B T : ℝ) : Prop :=
  U = ε / (Real.exp (ε / (k_B * T)) + 1)

/-- Everything the result needs. -/
def assumptions (U ε k_B T P_0 P_1 : ℝ) : Prop :=
  0 < k_B ∧ 0 < T ∧ 0 < P_0 ∧ P_0 + P_1 = 1 ∧ U = P_1 * ε ∧
    Phybook.boltzmann_ratio.formula P_1 P_0 ε 0 k_B T

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (U ε k_B T P_0 P_1 : ℝ),
    assumptions U ε k_B T P_0 P_1 → formula U ε k_B T

end Phybook.two_level_energy
