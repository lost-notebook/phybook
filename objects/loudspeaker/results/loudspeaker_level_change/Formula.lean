module

public import Mathlib
public import physics.waves_and_acoustics.sound.spherical_spreading.Formula
public import physics.waves_and_acoustics.sound.sound_level.Formula

@[expose] public section

namespace Phybook.loudspeaker_level_change

/-- Loudspeaker: level change with distance: `d_beta = 20 * log10(r_1 / r_2)`. `d_beta`: change in
level when moving from r_1 to r_2 (dB); `r_1`: first distance (m); `r_2`: second distance (m). -/
def formula (Δβ r_1 r_2 : ℝ) : Prop :=
  Δβ = 20 * Real.logb 10 (r_1 / r_2)

/-- Everything the result needs. -/
def assumptions (Δβ r_1 r_2 P I_0 I_1 I_2 β_1 β_2 : ℝ) : Prop :=
  0 < P ∧ 0 < I_0 ∧ 0 < r_1 ∧ 0 < r_2 ∧ Phybook.spherical_spreading.formula I_1 P r_1 ∧
    Phybook.spherical_spreading.formula I_2 P r_2 ∧ Phybook.sound_level.formula β_1 I_1 I_0 ∧
    Phybook.sound_level.formula β_2 I_2 I_0 ∧ Δβ = β_2 - β_1

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (Δβ r_1 r_2 P I_0 I_1 I_2 β_1 β_2 : ℝ),
    assumptions Δβ r_1 r_2 P I_0 I_1 I_2 β_1 β_2 → formula Δβ r_1 r_2

end Phybook.loudspeaker_level_change
