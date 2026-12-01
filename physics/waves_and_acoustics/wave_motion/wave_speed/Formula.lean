module

public import Mathlib
public import physics.classical_mechanics.motion.average_velocity.Formula

@[expose] public section

namespace Phybook.wave_speed

/-- Wave speed, frequency and wavelength: `v = f * lam`. `v`: wave speed (m/s); `f`: frequency (Hz);
`lam`: wavelength (m). -/
def formula (v f lam : ℝ) : Prop :=
  v = f * lam

/-- Everything the result needs. -/
def assumptions (v f lam T : ℝ) : Prop :=
  0 < T ∧ f = 1 / T ∧ Phybook.average_velocity.formula v lam T

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (v f lam T : ℝ),
    assumptions v f lam T → formula v f lam

end Phybook.wave_speed
