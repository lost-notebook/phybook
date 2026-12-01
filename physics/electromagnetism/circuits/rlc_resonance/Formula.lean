module

public import Mathlib

@[expose] public section

namespace Phybook.rlc_resonance

/-- RLC resonance: `omega_0 = 1 / sqrt(L * C)`. `omega_0`: resonant angular frequency (rad/s); `L`:
inductance (H); `C`: capacitance (F). -/
def formula (ω_0 L C : ℝ) : Prop :=
  ω_0 = 1 / Real.sqrt (L * C)

/-- Everything the result needs. -/
def assumptions (ω_0 L C : ℝ) : Prop :=
  0 < ω_0 ∧ 0 < L ∧ 0 < C ∧ ω_0 * L - 1 / (ω_0 * C) = 0

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (ω_0 L C : ℝ),
    assumptions ω_0 L C → formula ω_0 L C

end Phybook.rlc_resonance
