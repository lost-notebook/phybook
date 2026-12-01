module

public import Mathlib
public import physics.materials_and_solid_mechanics.thermal_expansion.linear_thermal_expansion.Formula
public import physics.materials_and_solid_mechanics.strain.normal_strain.Formula
public import physics.materials_and_solid_mechanics.elasticity.youngs_modulus.Formula

@[expose] public section

namespace Phybook.thermal_stress

/-- Thermal stress in a fixed bar: `sigma = -E * alpha * dT`. `sigma`: stress, negative when
squashed (Pa); `E`: Young's modulus (Pa); `alpha`: expansion coefficient (1/K); `dT`: change in
temperature (K). -/
def formula (σ E α ΔT : ℝ) : Prop :=
  σ = -E * α * ΔT

/-- Everything the result needs. -/
def assumptions (σ E α ΔT ε ΔL L_0 ε_T : ℝ) : Prop :=
  0 < L_0 ∧ Phybook.linear_thermal_expansion.formula ΔL α L_0 ΔT ∧
    Phybook.normal_strain.formula ε_T ΔL L_0 ∧ ε_T + ε = 0 ∧ Phybook.youngs_modulus.formula σ E ε

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (σ E α ΔT ε ΔL L_0 ε_T : ℝ),
    assumptions σ E α ΔT ε ΔL L_0 ε_T → formula σ E α ΔT

end Phybook.thermal_stress
