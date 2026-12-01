module

public import Mathlib

@[expose] public section

namespace Phybook.fusion_coulomb_barrier

/-- Electric barrier to nuclear fusion: `U = k * Z_1 * Z_2 * e**2 / r`. `U`: electric potential
energy (J); `k`: Coulomb constant (N*m^2/C^2); `Z_1`: protons in nucleus 1; `Z_2`: protons in
nucleus 2; `e`: size of an electron's charge (C); `r`: distance between their centres (m). -/
def formula (U k Z_1 Z_2 e r : ℝ) : Prop :=
  U = k * Z_1 * Z_2 * e ^ 2 / r

end Phybook.fusion_coulomb_barrier
