module

public import Mathlib

@[expose] public section

namespace Phybook.damped_frequency

/-- Damped oscillation: `gamma = b / (2 * m); omega_d = sqrt(k / m - (b / (2 * m))**2)`. `gamma`:
how quickly the movement dies away (1/s); `b`: damping coefficient (kg/s); `m`: mass (kg);
`omega_d`: angular frequency with damping (rad/s); `k`: spring constant (N/m). -/
def formula (γ b m ω_d k : ℝ) : Prop :=
  γ = b / (2 * m) ∧ ω_d = Real.sqrt (k / m - (b / (2 * m)) ^ 2)

/-- Everything the result needs. -/
def assumptions (γ b m ω_d k : ℝ) : Prop :=
  0 < m ∧ 0 < ω_d ∧ m * (γ ^ 2 - ω_d ^ 2) - b * γ + k = 0 ∧
    b * ω_d - 2 * m * γ * ω_d = 0

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (γ b m ω_d k : ℝ),
    assumptions γ b m ω_d k → formula γ b m ω_d k

end Phybook.damped_frequency
