module

public import Mathlib
public import physics.waves_and_acoustics.wave_motion.wave_speed.Formula

@[expose] public section

namespace Phybook.open_pipe_frequency

/-- Air column open at both ends: `f_n = n * c / (2 * L)`. `f_n`: resonant frequency (Hz); `n`:
harmonic number: 1, 2, 3, ...; `c`: speed of sound in the tube (m/s); `L`: effective length of
the air column (m). -/
def formula (f_n n c L : ℝ) : Prop :=
  f_n = n * c / (2 * L)

/-- Everything the result needs. -/
def assumptions (f_n n c L lam : ℝ) : Prop :=
  0 < lam ∧ 0 < n ∧ L = n * lam / 2 ∧ Phybook.wave_speed.formula c f_n lam

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (f_n n c L lam : ℝ),
    assumptions f_n n c L lam → formula f_n n c L

end Phybook.open_pipe_frequency
