module

public import Mathlib

@[expose] public section

namespace Phybook.snells_law

/-- Snell's law: `n_1 * sin(theta_1) = n_2 * sin(theta_2)`. `n_1`: refractive index of material 1;
`theta_1`: angle in material 1 (rad); `n_2`: refractive index of material 2; `theta_2`: angle in
material 2 (rad). -/
def formula (n_1 θ_1 n_2 θ_2 : ℝ) : Prop :=
  n_1 * Real.sin θ_1 = n_2 * Real.sin θ_2

end Phybook.snells_law
