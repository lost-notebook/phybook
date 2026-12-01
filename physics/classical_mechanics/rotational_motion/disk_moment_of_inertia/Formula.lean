module

public import Mathlib

@[expose] public section

namespace Phybook.disk_moment_of_inertia

/-- Moment of inertia of a solid disk: `I = M * R**2 / 2`. `I`: moment of inertia about the axis
through the disk's centre (kg*m^2); `M`: mass of the disk (kg); `R`: radius of the disk (m). -/
def formula (I M R : ℝ) : Prop :=
  I = M * R ^ 2 / 2

/-- Everything the result needs. -/
def assumptions (I M R σ : ℝ) : Prop :=
  0 < R ∧ 0 < σ ∧ M = σ * (Real.pi * R ^ 2) ∧
    I = ∫ r in (0 : ℝ)..R, r ^ 2 * (σ * (2 * Real.pi * r))

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (I M R σ : ℝ),
    assumptions I M R σ → formula I M R

end Phybook.disk_moment_of_inertia
