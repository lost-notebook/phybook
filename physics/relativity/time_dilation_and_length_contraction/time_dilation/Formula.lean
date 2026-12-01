module

public import Mathlib
public import physics.relativity.spacetime.lorentz_factor.Formula

@[expose] public section

namespace Phybook.time_dilation

/-- Time dilation: `dt = gam * dtau`. `dt`: time between two events in the other frame (s); `gam`:
Lorentz factor; `dtau`: time measured by a clock at both events (proper time) (s). -/
def formula (Δt γ Δτ : ℝ) : Prop :=
  Δt = γ * Δτ

/-- Everything the result needs. -/
def assumptions (Δt γ Δτ v c_0 : ℝ) : Prop :=
  0 < c_0 ∧ 0 ≤ v ∧ v < c_0 ∧ 0 < Δt ∧ 0 < Δτ ∧ Phybook.lorentz_factor.formula γ v c_0 ∧
    (c_0 * Δt) ^ 2 = (v * Δt) ^ 2 + (c_0 * Δτ) ^ 2

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (Δt γ Δτ v c_0 : ℝ),
    assumptions Δt γ Δτ v c_0 → formula Δt γ Δτ

end Phybook.time_dilation
