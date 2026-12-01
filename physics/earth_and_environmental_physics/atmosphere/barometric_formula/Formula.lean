module

public import Mathlib

@[expose] public section

namespace Phybook.barometric_formula

/-- Air pressure with height (constant temperature): `p = p_0 * exp(-M * g * h / (R * T))`. `p`:
pressure at height h (Pa); `p_0`: pressure at the starting height (Pa); `M`: mass of one mole of
air (kg/mol); `g`: strength of gravity (m/s^2); `h`: height above the starting point (m); `R`:
gas constant (J/(mol*K)); `T`: constant absolute temperature (K). -/
def formula (p p_0 M g h R T : ℝ) : Prop :=
  p = p_0 * Real.exp (-M * g * h / (R * T))

/-- Everything the result needs. -/
def assumptions (p p_0 M g h R T k : ℝ) (y ρ : ℝ → ℝ) : Prop :=
  0 < R ∧ 0 < T ∧ k = M * g / (R * T) ∧ (∀ s, HasDerivAt y (-(ρ s * g)) s) ∧
    (∀ s, ρ s = y s * M / (R * T)) ∧ y 0 = p_0 ∧ p = y h

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (p p_0 M g h R T k : ℝ) (y ρ : ℝ → ℝ),
    assumptions p p_0 M g h R T k y ρ → formula p p_0 M g h R T

end Phybook.barometric_formula
