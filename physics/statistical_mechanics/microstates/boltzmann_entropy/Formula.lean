module

public import Mathlib

@[expose] public section

namespace Phybook.boltzmann_entropy

/-- Boltzmann's entropy formula: `S = k_B * log(W_m)`. `S`: entropy (J/K); `k_B`: Boltzmann constant
(J/K); `W_m`: number of equally likely microscopic arrangements. -/
def formula (S k_B W_m : ℝ) : Prop :=
  S = k_B * Real.log W_m

end Phybook.boltzmann_entropy
