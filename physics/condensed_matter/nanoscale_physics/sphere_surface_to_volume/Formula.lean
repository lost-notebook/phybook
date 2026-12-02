module

public import Mathlib

@[expose] public section

namespace Phybook.sphere_surface_to_volume

/-- Surface-to-volume ratio of a sphere: `a_v = 3 / r`. `a_v`: surface area divided by volume (1/m);
`r`: radius (m). In the assumptions, `S_A` is the surface area (m^2) and `V` the volume (m^3). -/
def formula (a_v r : ℝ) : Prop :=
  a_v = 3 / r

/-- Everything the result needs. -/
def assumptions (a_v r S_A V : ℝ) : Prop :=
  0 < r ∧ S_A = 4 * Real.pi * r ^ 2 ∧ V = 4 * Real.pi * r ^ 3 / 3 ∧ a_v = S_A / V

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (a_v r S_A V : ℝ),
    assumptions a_v r S_A V → formula a_v r

end Phybook.sphere_surface_to_volume
