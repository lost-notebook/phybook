module

public import Mathlib
public import physics.classical_mechanics.motion.instantaneous_velocity.Formula
public import physics.classical_mechanics.motion.instantaneous_acceleration.Formula

@[expose] public section

namespace Phybook.simple_harmonic_motion

/-- In simple harmonic motion, the acceleration `a` (m/s²) is `-ω² x`. `x` is the distance from the
balance point (m), with its sign, and `ω` is the angular frequency (rad/s). -/
def formula (a : ℝ → ℝ) (ω : ℝ) (x : ℝ → ℝ) : Prop :=
  ∀ t : ℝ, a t = -ω ^ 2 * x t

/-- Everything the result needs. -/
def assumptions (a : ℝ → ℝ) (ω : ℝ) (x v : ℝ → ℝ) (A φ : ℝ) : Prop :=
  x = (fun t => A * Real.cos (ω * t + φ)) ∧ Phybook.instantaneous_velocity.formula x v ∧
    Phybook.instantaneous_acceleration.formula v a

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (a : ℝ → ℝ) (ω : ℝ) (x v : ℝ → ℝ) (A φ : ℝ),
    assumptions a ω x v A φ → formula a ω x

end Phybook.simple_harmonic_motion
