module

public import Mathlib
public import physics.waves_and_acoustics.wave_interference.wave_superposition.Formula

@[expose] public section

namespace Phybook.two_wave_interference

/-- Interference of two equal waves: `A_r = 2 * A * cos(phi / 2)`. `A_r`: combined amplitude, which
can be negative (m); `A`: amplitude of each wave (m); `phi`: phase difference (rad). -/
def formula (A_r A φ : ℝ) : Prop :=
  A_r = 2 * A * Real.cos (φ / 2)

/-- Everything the result needs. -/
def assumptions (A_r A φ : ℝ) (y : ℝ → ℝ) : Prop :=
  (∀ s, Phybook.wave_superposition.formula (y s) (A * Real.sin s) (A * Real.sin (s + φ))) ∧
    ∀ s, y s = A_r * Real.sin (s + φ / 2)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (A_r A φ : ℝ) (y : ℝ → ℝ),
    assumptions A_r A φ y → formula A_r A φ

end Phybook.two_wave_interference
