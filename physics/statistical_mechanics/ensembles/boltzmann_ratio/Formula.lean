module

public import Mathlib

@[expose] public section

namespace Phybook.boltzmann_ratio

/-- Boltzmann probability ratio: `P_2 / P_1 = exp(-(E_2 - E_1) / (k_B * T))`. `P_2`: probability of
state 2; `P_1`: probability of state 1; `E_2`: energy of state 2 (J); `E_1`: energy of state 1
(J); `k_B`: Boltzmann constant (J/K); `T`: absolute temperature (K). -/
def formula (P_2 P_1 E_2 E_1 k_B T : ℝ) : Prop :=
  P_2 / P_1 = Real.exp (-(E_2 - E_1) / (k_B * T))

end Phybook.boltzmann_ratio
