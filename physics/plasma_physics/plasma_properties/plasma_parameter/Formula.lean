module

public import Mathlib

@[expose] public section

namespace Phybook.plasma_parameter

/-- Electrons in a Debye sphere: `N_D = 4 * pi * n_e * lam_D**3 / 3`. `N_D`: electrons inside one
Debye sphere; `n_e`: electrons in each cubic metre (1/m^3); `lam_D`: Debye length (m). -/
def formula (N_D n_e lam_D : ℝ) : Prop :=
  N_D = 4 * Real.pi * n_e * lam_D ^ 3 / 3

end Phybook.plasma_parameter
