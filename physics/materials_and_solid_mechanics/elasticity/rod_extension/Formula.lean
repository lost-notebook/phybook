module

public import Mathlib
public import physics.materials_and_solid_mechanics.stress.normal_stress.Formula
public import physics.materials_and_solid_mechanics.strain.normal_strain.Formula
public import physics.materials_and_solid_mechanics.elasticity.youngs_modulus.Formula

@[expose] public section

namespace Phybook.rod_extension

/-- Stretch of a rod: `dL = F * L_0 / (A * E)`. `dL`: change in length (m); `F`: pulling force (N);
`L_0`: original length (m); `A`: cross-sectional area (m^2); `E`: Young's modulus (Pa). -/
def formula (ΔL F L_0 A E : ℝ) : Prop :=
  ΔL = F * L_0 / (A * E)

/-- Everything the result needs. -/
def assumptions (ΔL F L_0 A E σ ε : ℝ) : Prop :=
  0 < L_0 ∧ 0 < A ∧ 0 < E ∧ Phybook.normal_stress.formula σ F A ∧
    Phybook.normal_strain.formula ε ΔL L_0 ∧ Phybook.youngs_modulus.formula σ E ε

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (ΔL F L_0 A E σ ε : ℝ),
    assumptions ΔL F L_0 A E σ ε → formula ΔL F L_0 A E

end Phybook.rod_extension
