module

public import Mathlib
public import physics.condensed_matter.semiconductors.mass_action.Formula

@[expose] public section

namespace Phybook.intrinsic_concentration

/-- Carriers in an undoped semiconductor: `n_i = sqrt(N_c * N_v) * exp(-E_g / (2 * k_B * T))`.
`n_i`: electrons, and also holes, in each cubic metre (1/m^3); `N_c`: effective number of states
for electrons (1/m^3); `N_v`: effective number of states for holes (1/m^3); `E_g`: band gap (J);
`k_B`: Boltzmann constant (J/K); `T`: absolute temperature (K). -/
def formula (n_i N_c N_v E_g k_B T : ℝ) : Prop :=
  n_i = Real.sqrt (N_c * N_v) * Real.exp (-E_g / (2 * k_B * T))

/-- Everything the result needs. -/
def assumptions (n_i N_c N_v E_g k_B T : ℝ) : Prop :=
  0 < n_i ∧ 0 < N_c ∧ 0 < N_v ∧ 0 < k_B ∧ 0 < T ∧
    Phybook.mass_action.formula n_i n_i N_c N_v E_g k_B T

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (n_i N_c N_v E_g k_B T : ℝ),
    assumptions n_i N_c N_v E_g k_B T → formula n_i N_c N_v E_g k_B T

end Phybook.intrinsic_concentration
