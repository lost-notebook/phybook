module

public import Mathlib

@[expose] public section

namespace Phybook.mass_action

/-- Electrons and holes in a semiconductor: `n * p = N_c * N_v * exp(-E_g / (k_B * T))`. `n`:
electrons in each cubic metre (1/m^3); `p`: holes in each cubic metre (1/m^3); `N_c`: effective
number of states for electrons (1/m^3); `N_v`: effective number of states for holes (1/m^3);
`E_g`: band gap (J); `k_B`: Boltzmann constant (J/K); `T`: absolute temperature (K). -/
def formula (n p N_c N_v E_g k_B T : ℝ) : Prop :=
  n * p = N_c * N_v * Real.exp (-E_g / (k_B * T))

/-- Everything the result needs. -/
def assumptions (n p N_c N_v E_g k_B T E_c E_v E_F : ℝ) : Prop :=
  0 < k_B ∧ 0 < T ∧ E_g = E_c - E_v ∧
    n = N_c * Real.exp (-(E_c - E_F) / (k_B * T)) ∧
    p = N_v * Real.exp (-(E_F - E_v) / (k_B * T))

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (n p N_c N_v E_g k_B T E_c E_v E_F : ℝ),
    assumptions n p N_c N_v E_g k_B T E_c E_v E_F → formula n p N_c N_v E_g k_B T

end Phybook.mass_action
