module

public import Mathlib

@[expose] public section

namespace Phybook.thin_lens_equation

/-- Thin lens equation: `1 / f = 1 / d_o + 1 / d_i`. `f`: focal length (m); `d_o`: distance from the
object to the lens (m); `d_i`: distance from the lens to the image (m). -/
def formula (f d_o d_i : ℝ) : Prop :=
  1 / f = 1 / d_o + 1 / d_i

/-- Everything the result needs. -/
def assumptions (f d_o d_i h_o h_i : ℝ) : Prop :=
  0 < f ∧ 0 < d_o ∧ 0 < d_i ∧ 0 < h_o ∧ h_i / h_o = d_i / d_o ∧
    h_i / h_o = (d_i - f) / f

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (f d_o d_i h_o h_i : ℝ),
    assumptions f d_o d_i h_o h_i → formula f d_o d_i

end Phybook.thin_lens_equation
