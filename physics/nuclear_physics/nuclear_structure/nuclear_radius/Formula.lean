module

public import Mathlib

@[expose] public section

namespace Phybook.nuclear_radius

/-- Approximate nuclear radius: `r_n = r_0 * A_n**(1/3)`. `r_n`: approximate nuclear radius (m);
`r_0`: measured constant, about 1.2 × 10⁻¹⁵ m (m); `A_n`: number of protons and neutrons. -/
def formula (r_n r_0 A_n : ℝ) : Prop :=
  r_n = r_0 * A_n ^ (1 / 3 : ℝ)

end Phybook.nuclear_radius
