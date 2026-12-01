module

public import Mathlib
public import physics.waves_and_acoustics.sound.sound_intensity.Formula

@[expose] public section

namespace Phybook.spherical_spreading

/-- Sound spreading with distance: `I = P / (4 * pi * r**2)`. `I`: intensity (W/m^2); `P`: total
power sent out (W); `r`: distance from the source (m). -/
def formula (I P r : ℝ) : Prop :=
  I = P / (4 * Real.pi * r ^ 2)

/-- Everything the result needs. -/
def assumptions (I P r A : ℝ) : Prop :=
  0 < r ∧ A = 4 * Real.pi * r ^ 2 ∧ Phybook.sound_intensity.formula I P A

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (I P r A : ℝ),
    assumptions I P r A → formula I P r

end Phybook.spherical_spreading
