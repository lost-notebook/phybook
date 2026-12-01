module

public import Mathlib
public import physics.optics.refraction.snells_law.Formula

@[expose] public section

namespace Phybook.critical_angle

/-- Critical angle: `sin(theta_c) = n_2 / n_1`. `theta_c`: critical angle (rad); `n_2`: refractive
index of the outer material; `n_1`: refractive index of the material the light starts in. -/
def formula (θ_c n_2 n_1 : ℝ) : Prop :=
  Real.sin θ_c = n_2 / n_1

/-- Everything the result needs. -/
def assumptions (θ_c n_2 n_1 : ℝ) : Prop :=
  0 < n_2 ∧ n_2 < n_1 ∧ Phybook.snells_law.formula n_1 θ_c n_2 (Real.pi / 2)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (θ_c n_2 n_1 : ℝ),
    assumptions θ_c n_2 n_1 → formula θ_c n_2 n_1

end Phybook.critical_angle
