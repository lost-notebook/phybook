module

public import Mathlib
public import physics.materials_and_solid_mechanics.bending.bending_strain.Formula

@[expose] public section

namespace Phybook.paper_clip_surface_strain

/-- Paper clip: strain at the outside of the bend: `eps = d_w / (2 * R_b)`. `eps`: strain at the
outside of the bend; `d_w`: wire diameter (m); `R_b`: radius of the bend, measured to the centre
of the wire (m). -/
def formula (ε d_w R_b : ℝ) : Prop :=
  ε = d_w / (2 * R_b)

/-- Everything the result needs. -/
def assumptions (ε d_w R_b : ℝ) : Prop :=
  0 < d_w ∧ 0 < R_b ∧ d_w < 2 * R_b ∧ Phybook.bending_strain.formula ε (d_w / 2) R_b

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (ε d_w R_b : ℝ),
    assumptions ε d_w R_b → formula ε d_w R_b

end Phybook.paper_clip_surface_strain
