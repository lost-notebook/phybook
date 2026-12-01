module

public import Mathlib

@[expose] public section

namespace Phybook.translation_symmetry

/-- Momentum from space symmetry: `p_1 = p_2`. `p_1`: canonical momentum at time 1 (kg*m/s); `p_2`:
canonical momentum at time 2 (kg*m/s). -/
def formula (p_1 p_2 : ℝ) : Prop :=
  p_1 = p_2

/-- Everything the result needs. -/
def assumptions (p_1 p_2 t₁ t₂ : ℝ) (p L_x : ℝ → ℝ) : Prop :=
  (∀ t, HasDerivAt p (L_x t) t) ∧ (∀ t, L_x t = 0) ∧ p_1 = p t₁ ∧ p_2 = p t₂

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (p_1 p_2 t₁ t₂ : ℝ) (p L_x : ℝ → ℝ),
    assumptions p_1 p_2 t₁ t₂ p L_x → formula p_1 p_2

end Phybook.translation_symmetry
