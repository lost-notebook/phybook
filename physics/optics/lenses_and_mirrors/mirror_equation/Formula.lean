module

public import Mathlib

@[expose] public section

namespace Phybook.mirror_equation

/-- Curved mirror equation: `1 / d_o + 1 / d_i = 2 / R`. `d_o`: distance from the object to the
mirror (m); `d_i`: distance from the image to the mirror (m); `R`: radius of the mirror's curve
(m). -/
def formula (d_o d_i R : ℝ) : Prop :=
  1 / d_o + 1 / d_i = 2 / R

/-- Everything the result needs. -/
def assumptions (d_o d_i R h_o h_i : ℝ) : Prop :=
  0 < d_i ∧ 0 < R ∧ R < d_o ∧ 0 < h_o ∧ h_i / h_o = d_i / d_o ∧
    h_i / h_o = (R - d_i) / (d_o - R)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (d_o d_i R h_o h_i : ℝ),
    assumptions d_o d_i R h_o h_i → formula d_o d_i R

end Phybook.mirror_equation
