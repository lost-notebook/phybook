module

public import Mathlib

@[expose] public section

namespace Phybook.built_in_voltage

/-- Built-in voltage of a p–n junction: `V_bi = (k_B * T / q) * log(N_A * N_D / n_i**2)`. `V_bi`:
built-in voltage (V); `k_B`: Boltzmann constant (J/K); `T`: absolute temperature (K); `q`: size
of an electron's charge (C); `N_A`: acceptor atoms on the p side (1/m^3); `N_D`: donor atoms on
the n side (1/m^3); `n_i`: undoped carrier concentration (1/m^3). -/
def formula (V_bi k_B T q N_A N_D n_i : ℝ) : Prop :=
  V_bi = k_B * T / q * Real.log (N_A * N_D / n_i ^ 2)

/-- Everything the result needs. -/
def assumptions (V_bi k_B T q N_A N_D n_i : ℝ) : Prop :=
  0 < k_B ∧ 0 < T ∧ 0 < q ∧ 0 < N_A ∧ 0 < N_D ∧ 0 < n_i ∧
    N_D = n_i ^ 2 / N_A * Real.exp (q * V_bi / (k_B * T))

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (V_bi k_B T q N_A N_D n_i : ℝ),
    assumptions V_bi k_B T q N_A N_D n_i → formula V_bi k_B T q N_A N_D n_i

end Phybook.built_in_voltage
