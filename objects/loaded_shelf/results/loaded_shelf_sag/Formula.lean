module

public import Mathlib
public import physics.classical_mechanics.statics.uniform_load.Formula
public import physics.materials_and_solid_mechanics.bending.rectangle_second_moment.Formula
public import physics.materials_and_solid_mechanics.bending.beam_sag_uniform_load.Formula

@[expose] public section

namespace Phybook.loaded_shelf_sag

/-- Loaded shelf: sag at the middle: `d = 5 * W * L**3 / (32 * E * b * h**3)`. `d`: sag at the
middle (m); `W`: total evenly spread load (N); `L`: distance between the supports (m); `E`:
Young's modulus (Pa); `b`: depth from front to back (m); `h`: thickness (m). -/
def formula (d W L E b h : ℝ) : Prop :=
  d = 5 * W * L ^ 3 / (32 * E * b * h ^ 3)

/-- Everything the result needs. -/
def assumptions (d W L E b h w I x_F : ℝ) : Prop :=
  0 < L ∧ 0 < E ∧ 0 < b ∧ 0 < h ∧ 0 < w ∧ Phybook.uniform_load.formula W w L x_F ∧
    Phybook.rectangle_second_moment.formula I b h ∧
    Phybook.beam_sag_uniform_load.formula d w L E I

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (d W L E b h w I x_F : ℝ),
    assumptions d W L E b h w I x_F → formula d W L E b h

end Phybook.loaded_shelf_sag
