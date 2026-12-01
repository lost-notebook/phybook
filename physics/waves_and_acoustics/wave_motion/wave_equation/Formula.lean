module

public import Mathlib

@[expose] public section

namespace Phybook.wave_equation

/-- For a wave `y` (m) with speed `v` (m/s), the second derivative in time `y_tt` (m/s²) is `v²`
times the second derivative in space `y_xx` (1/m). -/
def formula (y_tt y_xx : ℝ → ℝ → ℝ) (v : ℝ) : Prop :=
  ∀ x t : ℝ, y_tt x t = v ^ 2 * y_xx x t

/-- Everything the result needs. `g` moves forward and `h` moves backward. -/
def assumptions (y_tt y_xx : ℝ → ℝ → ℝ) (v : ℝ) (y y_t y_x : ℝ → ℝ → ℝ)
    (g g₁ g₂ h h₁ h₂ : ℝ → ℝ) : Prop :=
  0 < v ∧ (∀ x t, y x t = g (x - v * t) + h (x + v * t)) ∧
    (∀ u, HasDerivAt g (g₁ u) u) ∧ (∀ u, HasDerivAt g₁ (g₂ u) u) ∧
    (∀ u, HasDerivAt h (h₁ u) u) ∧ (∀ u, HasDerivAt h₁ (h₂ u) u) ∧
    (∀ x t, HasDerivAt (fun s => y x s) (y_t x t) t) ∧
    (∀ x t, HasDerivAt (fun s => y_t x s) (y_tt x t) t) ∧
    (∀ x t, HasDerivAt (fun z => y z t) (y_x x t) x) ∧
    (∀ x t, HasDerivAt (fun z => y_x z t) (y_xx x t) x)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (y_tt y_xx : ℝ → ℝ → ℝ) (v : ℝ) (y y_t y_x : ℝ → ℝ → ℝ) (g g₁ g₂ h h₁ h₂ : ℝ → ℝ),
    assumptions y_tt y_xx v y y_t y_x g g₁ g₂ h h₁ h₂ → formula y_tt y_xx v

end Phybook.wave_equation
