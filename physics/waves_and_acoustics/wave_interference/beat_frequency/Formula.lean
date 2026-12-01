module

public import Mathlib

@[expose] public section

namespace Phybook.beat_frequency

/-- Beats: `f_b = abs(f_1 - f_2)`. `f_b`: number of beats each second (Hz); `f_1`: frequency of
sound 1 (Hz); `f_2`: frequency of sound 2 (Hz). -/
def formula (f_b f_1 f_2 : ℝ) : Prop :=
  f_b = |f_1 - f_2|

/-- Everything the result needs. -/
def assumptions (f_b f_1 f_2 f_c : ℝ) : Prop :=
  f_c = |f_1 - f_2| / 2 ∧ f_b = 2 * f_c

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (f_b f_1 f_2 f_c : ℝ),
    assumptions f_b f_1 f_2 f_c → formula f_b f_1 f_2

end Phybook.beat_frequency
