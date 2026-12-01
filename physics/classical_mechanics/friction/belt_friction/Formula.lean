module

public import Mathlib

@[expose] public section

namespace Phybook.belt_friction

/-- Rope or belt around a drum: `T_2 = T_1 * exp(mu * phi)`. `T_2`: larger tension, just before it
slips (N); `T_1`: smaller tension (N); `mu`: coefficient of static friction; `phi`: angle in
contact with the drum (rad). -/
def formula (T_2 T_1 μ φ : ℝ) : Prop :=
  T_2 = T_1 * Real.exp (μ * φ)

/-- Everything the result needs. -/
def assumptions (T_2 T_1 μ φ : ℝ) (T : ℝ → ℝ) : Prop :=
  0 < T_1 ∧ 0 ≤ μ ∧ 0 ≤ φ ∧ (∀ s, HasDerivAt T (μ * T s) s) ∧ T 0 = T_1 ∧ T_2 = T φ

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (T_2 T_1 μ φ : ℝ) (T : ℝ → ℝ),
    assumptions T_2 T_1 μ φ T → formula T_2 T_1 μ φ

end Phybook.belt_friction
