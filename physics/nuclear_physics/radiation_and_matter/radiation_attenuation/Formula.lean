module

public import Mathlib

@[expose] public section

namespace Phybook.radiation_attenuation

/-- Radiation passing through a material: `I = I_0 * exp(-mu * x)`. `I`: direct intensity after the
material (W/m^2); `I_0`: starting intensity (W/m^2); `mu`: measured attenuation coefficient
(1/m); `x`: thickness (m). -/
def formula (I I_0 μ x : ℝ) : Prop :=
  I = I_0 * Real.exp (-μ * x)

/-- Everything the result needs. -/
def assumptions (I I_0 μ x k : ℝ) (y : ℝ → ℝ) : Prop :=
  k = μ ∧ (∀ s, HasDerivAt y (-(k * y s)) s) ∧ y 0 = I_0 ∧ I = y x

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (I I_0 μ x k : ℝ) (y : ℝ → ℝ),
    assumptions I I_0 μ x k y → formula I I_0 μ x

end Phybook.radiation_attenuation
