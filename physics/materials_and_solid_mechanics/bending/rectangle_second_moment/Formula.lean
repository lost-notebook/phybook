module

public import Mathlib

@[expose] public section

namespace Phybook.rectangle_second_moment

/-- Second moment of area of a rectangle: `I = b * h**3 / 12`. `I`: second moment of area (m^4);
`b`: width, along the bending axis (m); `h`: height, at right angles to the bending axis (m). -/
def formula (I b h : ℝ) : Prop :=
  I = b * h ^ 3 / 12

/-- Everything the result needs. -/
def assumptions (I b h : ℝ) : Prop :=
  0 < b ∧ 0 < h ∧ I = ∫ y in (-(h / 2))..(h / 2), y ^ 2 * b

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (I b h : ℝ),
    assumptions I b h → formula I b h

end Phybook.rectangle_second_moment
