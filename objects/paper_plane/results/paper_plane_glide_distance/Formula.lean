module

public import Mathlib
public import physics.fluid_dynamics.lift.lift_to_drag_ratio.Formula
public import physics.fluid_dynamics.lift.glide_ratio.Formula

@[expose] public section

namespace Phybook.paper_plane_glide_distance

/-- Paper plane: steady glide distance: `d = r_LD * h`. `d`: horizontal distance (m); `r_LD`: lift-
to-drag ratio; `h`: height lost during the steady glide (m). -/
def formula (d r_LD h : ℝ) : Prop :=
  d = r_LD * h

/-- Everything the result needs. -/
def assumptions (d r_LD h L F_d : ℝ) : Prop :=
  0 < h ∧ 0 < F_d ∧ Phybook.lift_to_drag_ratio.formula r_LD L F_d ∧
    Phybook.glide_ratio.formula d h L F_d

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (d r_LD h L F_d : ℝ),
    assumptions d r_LD h L F_d → formula d r_LD h

end Phybook.paper_plane_glide_distance
