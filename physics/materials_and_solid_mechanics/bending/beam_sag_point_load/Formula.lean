module

public import Mathlib

@[expose] public section

namespace Phybook.beam_sag_point_load

/-- Sag of a beam with a central load: `d = F * L**3 / (48 * E * I)`. `d`: sag at the middle (m);
`F`: load at the middle (N); `L`: distance between the supports (m); `E`: Young's modulus (Pa);
`I`: second moment of area (m^4). -/
def formula (d F L E I : ℝ) : Prop :=
  d = F * L ^ 3 / (48 * E * I)

/-- Everything the result needs. -/
def assumptions (d F L E I : ℝ) : Prop :=
  0 < L ∧ 0 < E ∧ 0 < I ∧ d = (∫ x in (0 : ℝ)..(L / 2), (F * x / 2) * x) / (E * I)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (d F L E I : ℝ),
    assumptions d F L E I → formula d F L E I

end Phybook.beam_sag_point_load
