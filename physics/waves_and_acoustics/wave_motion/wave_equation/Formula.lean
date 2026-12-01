module

public import Mathlib

@[expose] public section

namespace Phybook.wave_equation

/-- For a wave `y` (m) with speed `v` (m/s), the second derivative in time `y_tt` (m/s²) is `v²`
times the second derivative in space `y_xx` (1/m). -/
def formula (y_tt y_xx : ℝ → ℝ → ℝ) (v : ℝ) : Prop :=
  ∀ x t : ℝ, y_tt x t = v ^ 2 * y_xx x t

/-- Everything the result needs. -/
def assumptions (y_tt y_xx : ℝ → ℝ → ℝ) (v : ℝ) (y_t y_x : ℝ → ℝ → ℝ) (g g₁ g₂ : ℝ → ℝ) : Prop :=
  (∀ u, HasDerivAt g (g₁ u) u) ∧ (∀ u, HasDerivAt g₁ (g₂ u) u) ∧
    (∀ x t, HasDerivAt (fun s => g (x - v * s)) (y_t x t) t) ∧
    (∀ x t, HasDerivAt (fun s => y_t x s) (y_tt x t) t) ∧
    (∀ x t, HasDerivAt (fun z => g (z - v * t)) (y_x x t) x) ∧
    (∀ x t, HasDerivAt (fun z => y_x z t) (y_xx x t) x)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (y_tt y_xx : ℝ → ℝ → ℝ) (v : ℝ) (y_t y_x : ℝ → ℝ → ℝ) (g g₁ g₂ : ℝ → ℝ),
    assumptions y_tt y_xx v y_t y_x g g₁ g₂ → formula y_tt y_xx v

end Phybook.wave_equation
