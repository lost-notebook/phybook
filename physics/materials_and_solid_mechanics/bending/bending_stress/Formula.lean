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

/-- Everything the result needs. The beam is either straight, or bent in the direction `s`, which is
1 or -1. Then `s * y` is the distance toward the outside of the bend. -/
def assumptions (σ M y I E ε R_b s : ℝ) : Prop :=
  0 < E ∧ 0 < I ∧ Phybook.youngs_modulus.formula σ E ε ∧
    ((M = 0 ∧ ε = 0) ∨
      (0 < R_b ∧ -R_b < s * y ∧ (s = 1 ∨ s = -1) ∧ M = s * (E * I / R_b) ∧
        Phybook.bending_strain.formula ε (s * y) R_b))

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (σ M y I E ε R_b s : ℝ),
    assumptions σ M y I E ε R_b s → formula σ M y I

end Phybook.bending_stress
