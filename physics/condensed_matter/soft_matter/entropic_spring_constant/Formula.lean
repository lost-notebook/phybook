module

public import Mathlib

@[expose] public section

namespace Phybook.entropic_spring_constant

/-- Spring constant of a flexible polymer chain: `J = 3 * k_B * T / R2`. `J`: spring constant for
pulling the chain's ends apart (N/m); `k_B`: Boltzmann constant (J/K); `T`: absolute temperature
(K); `R2`: mean-square distance between the chain's ends when not pulled (m^2). -/
def formula (J k_B T R2 : ℝ) : Prop :=
  J = 3 * k_B * T / R2

end Phybook.entropic_spring_constant
