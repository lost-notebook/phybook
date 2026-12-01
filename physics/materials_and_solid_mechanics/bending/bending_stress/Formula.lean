module

public import Mathlib
public import physics.materials_and_solid_mechanics.bending.bending_strain.Formula
public import physics.materials_and_solid_mechanics.elasticity.youngs_modulus.Formula

@[expose] public section

namespace Phybook.bending_stress

/-- Bending stress: `sigma = M * y / I`. `sigma`: stress, positive when pulled (Pa); `M`: bending
moment, positive if it stretches the side where y is positive (N*m); `y`: distance from the
unstretched layer, with its sign (m); `I`: second moment of area (m^4). -/
def formula (σ M y I : ℝ) : Prop :=
  σ = M * y / I

/-- Everything the result needs. -/
def assumptions (σ M y I E ε R_b : ℝ) : Prop :=
  0 < E ∧ 0 < I ∧ 0 < R_b ∧ M = E * I / R_b ∧ Phybook.bending_strain.formula ε y R_b ∧
    Phybook.youngs_modulus.formula σ E ε

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (σ M y I E ε R_b : ℝ),
    assumptions σ M y I E ε R_b → formula σ M y I

end Phybook.bending_stress
