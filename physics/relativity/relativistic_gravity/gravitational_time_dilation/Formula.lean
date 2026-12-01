module

public import Mathlib
public import physics.relativity.black_holes.schwarzschild_radius.Formula

@[expose] public section

namespace Phybook.gravitational_time_dilation

/-- Gravitational time dilation: `dtau = dt * sqrt(1 - R_s / r)`. `dtau`: time on a still clock at
distance r (s); `dt`: time on a still clock far away (s); `R_s`: Schwarzschild radius (m); `r`:
Schwarzschild radial coordinate (m). -/
def formula (Δτ Δt R_s r : ℝ) : Prop :=
  Δτ = Δt * Real.sqrt (1 - R_s / r)

/-- Everything the result needs. -/
def assumptions (Δτ Δt R_s r G M c_0 : ℝ) : Prop :=
  0 < c_0 ∧ 0 ≤ Δτ ∧ 0 ≤ Δt ∧ 0 < r ∧ R_s < r ∧ Phybook.schwarzschild_radius.formula R_s G M c_0 ∧
    (c_0 * Δτ) ^ 2 = (1 - R_s / r) * (c_0 * Δt) ^ 2

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (Δτ Δt R_s r G M c_0 : ℝ),
    assumptions Δτ Δt R_s r G M c_0 → formula Δτ Δt R_s r

end Phybook.gravitational_time_dilation
