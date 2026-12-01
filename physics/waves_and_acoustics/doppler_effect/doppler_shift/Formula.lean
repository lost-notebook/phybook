module

public import Mathlib
public import physics.waves_and_acoustics.wave_motion.wave_speed.Formula

@[expose] public section

namespace Phybook.doppler_shift

/-- Doppler effect for sound: `f_o = f_s * (c + v_o) / (c - v_s)`. `f_o`: frequency heard by the
observer (Hz); `f_s`: frequency made by the source (Hz); `c`: speed of sound (m/s); `v_o`:
observer's speed toward the source, negative when moving away (m/s); `v_s`: source's speed
toward the observer, negative when moving away (m/s). -/
def formula (f_o f_s c v_o v_s : ℝ) : Prop :=
  f_o = f_s * (c + v_o) / (c - v_s)

/-- Everything the result needs. -/
def assumptions (f_o f_s c v_o v_s lam : ℝ) : Prop :=
  0 < f_s ∧ 0 < c ∧ v_s < c ∧ -c < v_o ∧ Phybook.wave_speed.formula (c - v_s) f_s lam ∧
    Phybook.wave_speed.formula (c + v_o) f_o lam

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (f_o f_s c v_o v_s lam : ℝ),
    assumptions f_o f_s c v_o v_s lam → formula f_o f_s c v_o v_s

end Phybook.doppler_shift
