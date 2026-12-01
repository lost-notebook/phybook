module

public import Mathlib

@[expose] public section

namespace Phybook.debye_length

/-- Electron Debye length: `lam_D = sqrt(eps_0 * k_B * T_e / (n_e * e**2))`. `lam_D`: electron Debye
length (m); `eps_0`: permittivity of empty space (F/m); `k_B`: Boltzmann constant (J/K); `T_e`:
electron temperature (K); `n_e`: electrons in each cubic metre (1/m^3); `e`: size of an
electron's charge (C). -/
def formula (lam_D ε_0 k_B T_e n_e e : ℝ) : Prop :=
  lam_D = Real.sqrt (ε_0 * k_B * T_e / (n_e * e ^ 2))

end Phybook.debye_length
