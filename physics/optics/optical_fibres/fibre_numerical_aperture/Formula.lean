module

public import Mathlib
public import physics.optics.refraction.snells_law.Formula
public import physics.optics.reflection.critical_angle.Formula

@[expose] public section

namespace Phybook.fibre_numerical_aperture

/-- Numerical aperture of an optical fibre: `NA = sqrt(n_1**2 - n_2**2)`. `NA`: numerical aperture;
`n_1`: refractive index of the fibre's core; `n_2`: refractive index around the core (cladding). -/
def formula (NA n_1 n_2 : ℝ) : Prop :=
  NA = Real.sqrt (n_1 ^ 2 - n_2 ^ 2)

/-- Everything the result needs. -/
def assumptions (NA n_1 n_2 θ_a θ_r θ_c : ℝ) : Prop :=
  0 < n_2 ∧ n_2 < n_1 ∧ 0 ≤ NA ∧ NA = Real.sin θ_a ∧ θ_r = Real.pi / 2 - θ_c ∧
    Phybook.snells_law.formula 1 θ_a n_1 θ_r ∧ Phybook.critical_angle.formula θ_c n_2 n_1

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (NA n_1 n_2 θ_a θ_r θ_c : ℝ),
    assumptions NA n_1 n_2 θ_a θ_r θ_c → formula NA n_1 n_2

end Phybook.fibre_numerical_aperture
