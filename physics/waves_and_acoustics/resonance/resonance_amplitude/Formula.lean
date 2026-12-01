module

public import Mathlib
public import physics.classical_mechanics.oscillations.forced_amplitude.Formula

@[expose] public section

namespace Phybook.resonance_amplitude

/-- Vibration size at the natural frequency: `A = F_0 / (b * omega_0)`. `A`: size of the steady
vibration, from the balance point (m); `F_0`: largest driving force (N); `b`: damping
coefficient (kg/s); `omega_0`: natural angular frequency without damping (rad/s). -/
def formula (A F_0 b ω_0 : ℝ) : Prop :=
  A = F_0 / (b * ω_0)

/-- Everything the result needs. -/
def assumptions (A F_0 b ω_0 k m : ℝ) : Prop :=
  0 < b ∧ 0 < ω_0 ∧ k = m * ω_0 ^ 2 ∧ Phybook.forced_amplitude.formula A F_0 k m ω_0 b

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (A F_0 b ω_0 k m : ℝ),
    assumptions A F_0 b ω_0 k m → formula A F_0 b ω_0

end Phybook.resonance_amplitude
