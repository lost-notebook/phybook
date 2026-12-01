module

public import Mathlib

@[expose] public section

namespace Phybook.string_wave_power

/-- Power of a wave on a string: `P = mu * omega**2 * A**2 * v / 2`. `P`: average power (W); `mu`:
mass of each metre of string (kg/m); `omega`: angular frequency (rad/s); `A`: amplitude (m);
`v`: wave speed (m/s). -/
def formula (P μ ω A v : ℝ) : Prop :=
  P = μ * ω ^ 2 * A ^ 2 * v / 2

/-- Everything the result needs. -/
def assumptions (P μ ω A v u : ℝ) : Prop :=
  0 < μ ∧ 0 < v ∧ u = μ * ω ^ 2 * A ^ 2 / 2 ∧ P = u * v

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (P μ ω A v u : ℝ),
    assumptions P μ ω A v u → formula P μ ω A v

end Phybook.string_wave_power
