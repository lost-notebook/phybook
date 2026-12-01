module

public import Mathlib
public import physics.materials_and_solid_mechanics.strain.normal_strain.Formula

@[expose] public section

namespace Phybook.bending_strain

/-- Bending strain: `eps = y / R_b`. `eps`: strain, positive when stretched; `y`: distance from the
unstretched layer, toward the outside of the bend (m); `R_b`: radius of the bend, measured to
the unstretched layer (m). -/
def formula (ε y R_b : ℝ) : Prop :=
  ε = y / R_b

/-- Everything the result needs. -/
def assumptions (ε y R_b θ ΔL : ℝ) : Prop :=
  0 < R_b ∧ -R_b < y ∧ 0 < θ ∧ ΔL = (R_b + y) * θ - R_b * θ ∧ Phybook.normal_strain.formula ε ΔL (R_b * θ)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (ε y R_b θ ΔL : ℝ),
    assumptions ε y R_b θ ΔL → formula ε y R_b

end Phybook.bending_strain
