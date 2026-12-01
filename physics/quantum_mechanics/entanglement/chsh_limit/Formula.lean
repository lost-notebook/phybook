module

public import Mathlib

@[expose] public section

namespace Phybook.chsh_limit

/-- CHSH limit for local hidden variables: `abs(S) <= 2`. `S`: CHSH value for four experiment
settings. -/
def formula (S : ℝ) : Prop :=
  |S| ≤ 2

/-- Everything the result needs. -/
def assumptions (S : ℝ) (n : ℕ) (w a₀ a₁ b₀ b₁ : Fin n → ℝ) : Prop :=
  (∀ j, 0 ≤ w j) ∧ ∑ j, w j = 1 ∧ (∀ j, |a₀ j| ≤ 1) ∧ (∀ j, |a₁ j| ≤ 1) ∧
    (∀ j, |b₀ j| ≤ 1) ∧ (∀ j, |b₁ j| ≤ 1) ∧
    S = ∑ j, w j * (a₀ j * b₀ j + a₀ j * b₁ j + a₁ j * b₀ j - a₁ j * b₁ j)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (S : ℝ) (n : ℕ) (w a₀ a₁ b₀ b₁ : Fin n → ℝ),
    assumptions S n w a₀ a₁ b₀ b₁ → formula S

end Phybook.chsh_limit
