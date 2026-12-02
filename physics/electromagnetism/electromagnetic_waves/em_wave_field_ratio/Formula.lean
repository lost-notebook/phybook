module

public import Mathlib

@[expose] public section

namespace Phybook.em_wave_field_ratio

/-- Electric and magnetic fields in a plane wave: `E_0 = c * B_0`. `E_0`: largest electric field
(V/m); `B_0`: largest magnetic field (T); `c`: wave speed (m/s). In the assumptions, `k` is the
wave number (rad/m) and `ω` the angular frequency (rad/s). -/
def formula (E_0 B_0 c : ℝ) : Prop :=
  E_0 = c * B_0

/-- Everything the result needs. -/
def assumptions (E_0 B_0 c k ω : ℝ) : Prop :=
  0 < k ∧ 0 < ω ∧ B_0 = k / ω * E_0 ∧ c = ω / k

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (E_0 B_0 c k ω : ℝ),
    assumptions E_0 B_0 c k ω → formula E_0 B_0 c

end Phybook.em_wave_field_ratio
