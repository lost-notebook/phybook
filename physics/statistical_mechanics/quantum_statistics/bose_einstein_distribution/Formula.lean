module

public import Mathlib

@[expose] public section

namespace Phybook.bose_einstein_distribution

/-- Bose–Einstein distribution: `f_n = 1 / (exp((E - mu_c) / (k_B * T)) - 1)`. `f_n`: average number
of particles in one state; `E`: energy of the state (J); `mu_c`: chemical potential (J); `k_B`:
Boltzmann constant (J/K); `T`: absolute temperature (K). -/
def formula (f_n E μ k_B T : ℝ) : Prop :=
  f_n = 1 / (Real.exp ((E - μ) / (k_B * T)) - 1)

end Phybook.bose_einstein_distribution
