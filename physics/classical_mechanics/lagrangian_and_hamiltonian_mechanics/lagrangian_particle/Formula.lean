module

public import Mathlib

@[expose] public section

namespace Phybook.lagrangian_particle

/-- Newton's law from a Lagrangian: `m * a = -dU_dx`. `m`: mass (kg); `a`: acceleration (m/s^2);
`dU_dx`: rate of change of potential energy with position (N). -/
def formula (m a dU_dx : ℝ) : Prop :=
  m * a = -dU_dx

/-- Everything the result needs. -/
def assumptions (m a dU_dx t x₀ v₀ : ℝ) (v U : ℝ → ℝ) (p L_x : ℝ) : Prop :=
  0 < m ∧ v t = v₀ ∧ HasDerivAt v a t ∧ HasDerivAt U dU_dx x₀ ∧
    (∀ w, HasDerivAt (fun u => m * u ^ 2 / 2 - U x₀) (m * w) w) ∧
    HasDerivAt (fun y => m * v₀ ^ 2 / 2 - U y) L_x x₀ ∧
    HasDerivAt (fun s => m * v s) p t ∧ p = L_x

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (m a dU_dx t x₀ v₀ : ℝ) (v U : ℝ → ℝ) (p L_x : ℝ),
    assumptions m a dU_dx t x₀ v₀ v U p L_x → formula m a dU_dx

end Phybook.lagrangian_particle
