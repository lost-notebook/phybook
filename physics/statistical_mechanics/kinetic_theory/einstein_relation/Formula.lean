module

public import Mathlib

@[expose] public section

namespace Phybook.einstein_relation

/-- Diffusion and mobility (Einstein relation): `D = mu_m * k_B * T`. `D`: diffusion coefficient
(m^2/s); `mu_m`: mobility, the drift speed for each newton of steady force (m/(N*s)); `k_B`:
Boltzmann constant (J/K); `T`: absolute temperature (K). -/
def formula (D μ_m k_B T : ℝ) : Prop :=
  D = μ_m * k_B * T

end Phybook.einstein_relation
