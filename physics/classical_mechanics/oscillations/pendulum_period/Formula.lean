module

public import Mathlib
public import physics.classical_mechanics.oscillations.simple_harmonic_motion.Formula
public import physics.classical_mechanics.oscillations.oscillation_period.Formula

@[expose] public section

namespace Phybook.pendulum_period

/-- Period of a simple pendulum (small swings): `T = 2 * pi * sqrt(L / g)`. `T`: period (s); `L`:
distance from the pivot to the mass (m); `g`: strength of gravity (m/s^2). -/
def formula (T L g : ℝ) : Prop :=
  T = 2 * Real.pi * Real.sqrt (L / g)

/-- Everything the result needs. -/
def assumptions (T L g ω : ℝ) (a θ : ℝ → ℝ) : Prop :=
  0 < L ∧ 0 < g ∧ 0 < ω ∧ θ 0 ≠ 0 ∧ Phybook.simple_harmonic_motion.formula a ω θ ∧
    (∀ t, a t = -(g / L) * θ t) ∧ Phybook.oscillation_period.formula T ω

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (T L g ω : ℝ) (a θ : ℝ → ℝ),
    assumptions T L g ω a θ → formula T L g

end Phybook.pendulum_period
