module

public import Mathlib
public import physics.nuclear_physics.radiation_and_matter.radiation_attenuation.Formula

@[expose] public section

namespace Phybook.half_value_layer

/-- Half-value layer: `x_h = log(2) / mu`. `x_h`: thickness that halves the direct intensity (m);
`mu`: measured attenuation coefficient (1/m). -/
def formula (x_h μ : ℝ) : Prop :=
  x_h = Real.log 2 / μ

/-- Everything the result needs. -/
def assumptions (x_h μ I_0 : ℝ) : Prop :=
  0 < μ ∧ 0 < I_0 ∧ Phybook.radiation_attenuation.formula (I_0 / 2) I_0 μ x_h

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (x_h μ I_0 : ℝ),
    assumptions x_h μ I_0 → formula x_h μ

end Phybook.half_value_layer
