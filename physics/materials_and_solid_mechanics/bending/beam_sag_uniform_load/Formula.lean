module

public import Mathlib

@[expose] public section

namespace Phybook.beam_sag_uniform_load

/-- Sag of a beam with an even load: `d = 5 * w * L**4 / (384 * E * I)`. `d`: sag at the middle (m);
`w`: load on each metre (N/m); `L`: distance between the supports (m); `E`: Young's modulus
(Pa); `I`: second moment of area (m^4). -/
def formula (d w L E I : ℝ) : Prop :=
  d = 5 * w * L ^ 4 / (384 * E * I)

/-- Everything the result needs. -/
def assumptions (d w L E I : ℝ) : Prop :=
  0 < L ∧ 0 < E ∧ 0 < I ∧ d = (∫ x in (0 : ℝ)..(L / 2), (w * L * x / 2 - w * x ^ 2 / 2) * x) / (E * I)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (d w L E I : ℝ),
    assumptions d w L E I → formula d w L E I

end Phybook.beam_sag_uniform_load
