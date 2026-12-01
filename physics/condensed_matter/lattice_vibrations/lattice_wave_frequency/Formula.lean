module

public import Mathlib

@[expose] public section

namespace Phybook.lattice_wave_frequency

/-- Vibrations in a line of atoms: `omega = 2 * sqrt(K / m) * abs(sin(k * a / 2))`. `omega`: angular
frequency (rad/s); `K`: spring constant between neighbouring atoms (N/m); `m`: mass of each atom
(kg); `k`: wave number (rad/m); `a`: distance between neighbouring atoms (m). -/
def formula (ω K m k a : ℝ) : Prop :=
  ω = 2 * Real.sqrt (K / m) * |Real.sin (k * a / 2)|

/-- Everything the result needs. -/
def assumptions (ω K m k a : ℝ) : Prop :=
  0 < K ∧ 0 < m ∧ 0 ≤ ω ∧ ∀ θ : ℝ, -(m * ω ^ 2 * Real.cos θ) =
    K * (Real.cos (θ + k * a) + Real.cos (θ - k * a) - 2 * Real.cos θ)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (ω K m k a : ℝ),
    assumptions ω K m k a → formula ω K m k a

end Phybook.lattice_wave_frequency
