module

public import Mathlib

@[expose] public section

namespace Phybook.forced_amplitude

/-- Forced vibration: `A = F_0 / sqrt((k - m * omega**2)**2 + (b * omega)**2)`. `A`: size of the
steady vibration, from the balance point (m); `F_0`: largest driving force (N); `k`: spring
constant (N/m); `m`: mass (kg); `omega`: driving angular frequency (rad/s); `b`: damping
coefficient (kg/s). -/
def formula (A F_0 k m ω b : ℝ) : Prop :=
  A = F_0 / Real.sqrt ((k - m * ω ^ 2) ^ 2 + (b * ω) ^ 2)

/-- Everything the result needs. -/
def assumptions (A F_0 k m ω b : ℝ) : Prop :=
  0 < m ∧ 0 < b ∧ 0 < ω ∧ A * ‖(⟨k - m * ω ^ 2, b * ω⟩ : ℂ)‖ = F_0

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (A F_0 k m ω b : ℝ),
    assumptions A F_0 k m ω b → formula A F_0 k m ω b

end Phybook.forced_amplitude
