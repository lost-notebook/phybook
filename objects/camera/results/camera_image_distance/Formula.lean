module

public import Mathlib
public import physics.optics.lenses_and_mirrors.thin_lens_equation.Formula

@[expose] public section

namespace Phybook.camera_image_distance

/-- Camera: distance from lens to sensor: `d_i = f * d_o / (d_o - f)`. `d_i`: distance from the lens
to the sensor for a sharp image (m); `f`: focal length (m); `d_o`: distance from the object to
the lens (m). -/
def formula (d_i f d_o : ℝ) : Prop :=
  d_i = f * d_o / (d_o - f)

/-- Everything the result needs. -/
def assumptions (d_i f d_o : ℝ) : Prop :=
  0 < f ∧ f < d_o ∧ 0 < d_i ∧ Phybook.thin_lens_equation.formula f d_o d_i

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (d_i f d_o : ℝ),
    assumptions d_i f d_o → formula d_i f d_o

end Phybook.camera_image_distance
