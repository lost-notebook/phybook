module

public import Mathlib

@[expose] public section

namespace Phybook.coupled_oscillators

/-- Two equal masses joined by springs: `omega_1 = sqrt(k / m); omega_2 = sqrt((k + 2 * k_c) / m)`.
`omega_1`: angular frequency when both masses move together (rad/s); `omega_2`: angular
frequency when they move in opposite directions (rad/s); `k`: constant of each outer spring
(N/m); `m`: mass of each object (kg); `k_c`: constant of the spring between them (N/m). -/
def formula (ω_1 ω_2 k m k_c : ℝ) : Prop :=
  ω_1 = Real.sqrt (k / m) ∧ ω_2 = Real.sqrt ((k + 2 * k_c) / m)

/-- Everything the result needs. -/
def assumptions (ω_1 ω_2 k m k_c A : ℝ) : Prop :=
  0 < m ∧ 0 < A ∧ 0 ≤ ω_1 ∧ 0 ≤ ω_2 ∧ k * A = m * ω_1 ^ 2 * A ∧
    (k + 2 * k_c) * A = m * ω_2 ^ 2 * A

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (ω_1 ω_2 k m k_c A : ℝ),
    assumptions ω_1 ω_2 k m k_c A → formula ω_1 ω_2 k m k_c

end Phybook.coupled_oscillators
