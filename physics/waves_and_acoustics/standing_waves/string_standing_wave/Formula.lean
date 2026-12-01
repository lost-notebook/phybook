module

public import Mathlib
public import physics.waves_and_acoustics.wave_motion.wave_speed.Formula

@[expose] public section

namespace Phybook.string_standing_wave

/-- Standing waves on a string: `f_n = n * v / (2 * L)`. `f_n`: frequency of harmonic n (Hz); `n`:
harmonic number: 1, 2, 3, ...; `v`: wave speed on the string (m/s); `L`: length between the
fixed ends (m). -/
def formula (f_n n v L : ℝ) : Prop :=
  f_n = n * v / (2 * L)

/-- Everything the result needs. -/
def assumptions (f_n n v L lam : ℝ) : Prop :=
  0 < lam ∧ 0 < n ∧ L = n * lam / 2 ∧ Phybook.wave_speed.formula v f_n lam

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (f_n n v L lam : ℝ),
    assumptions f_n n v L lam → formula f_n n v L

end Phybook.string_standing_wave
