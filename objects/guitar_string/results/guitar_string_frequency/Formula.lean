module

public import Mathlib
public import physics.waves_and_acoustics.wave_motion.string_wave_speed.Formula
public import physics.waves_and_acoustics.standing_waves.string_standing_wave.Formula

@[expose] public section

namespace Phybook.guitar_string_frequency

/-- Guitar string: lowest frequency: `f_1 = sqrt(F_T / mu) / (2 * L)`. `f_1`: lowest frequency (Hz);
`F_T`: tension (N); `mu`: mass of each metre of string (kg/m); `L`: vibrating length (m). -/
def formula (f_1 F_T μ L : ℝ) : Prop :=
  f_1 = Real.sqrt (F_T / μ) / (2 * L)

/-- Everything the result needs. -/
def assumptions (f_1 F_T μ L v : ℝ) : Prop :=
  0 < L ∧ 0 < μ ∧ Phybook.string_wave_speed.formula v F_T μ ∧ Phybook.string_standing_wave.formula f_1 1 v L

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (f_1 F_T μ L v : ℝ),
    assumptions f_1 F_T μ L v → formula f_1 F_T μ L

end Phybook.guitar_string_frequency
