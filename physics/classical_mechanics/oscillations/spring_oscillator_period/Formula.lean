module

public import Mathlib
public import physics.classical_mechanics.oscillations.simple_harmonic_motion.Formula
public import physics.classical_mechanics.forces.spring_force.Formula
public import physics.classical_mechanics.dynamics.newton_second_law.Formula
public import physics.classical_mechanics.oscillations.oscillation_period.Formula

@[expose] public section

namespace Phybook.spring_oscillator_period

/-- Period of a mass on a spring: `T = 2 * pi * sqrt(m / k)`. `T`: period (s); `m`: mass (kg); `k`:
spring constant (N/m). -/
def formula (T m k : ℝ) : Prop :=
  T = 2 * Real.pi * Real.sqrt (m / k)

/-- Everything the result needs. -/
def assumptions (T m k ω : ℝ) (a x F : ℝ → ℝ) : Prop :=
  0 < m ∧ 0 < k ∧ 0 < ω ∧ x 0 ≠ 0 ∧ Phybook.simple_harmonic_motion.formula a ω x ∧
    (∀ t, Phybook.spring_force.formula (F t) k (x t)) ∧
    (∀ t, Phybook.newton_second_law.formula (F t) m (a t)) ∧
    Phybook.oscillation_period.formula T ω

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (T m k ω : ℝ) (a x F : ℝ → ℝ),
    assumptions T m k ω a x F → formula T m k

end Phybook.spring_oscillator_period
