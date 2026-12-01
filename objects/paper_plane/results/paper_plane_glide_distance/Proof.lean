module

public import objects.paper_plane.results.paper_plane_glide_distance.Formula

public section

namespace Phybook.paper_plane_glide_distance

/-- Rearrange the steady glide formula to find the distance. -/
theorem proof : statement := by
  rintro d r_LD h L F_d ⟨hh, _, h1, h2⟩
  unfold Phybook.lift_to_drag_ratio.formula at h1
  unfold Phybook.glide_ratio.formula at h2
  unfold formula
  rw [h1, ← h2]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (d r_LD h L F_d : ℝ), assumptions d r_LD h L F_d := by
  exact ⟨2, 2, 1, 2, 1, by norm_num [assumptions, Phybook.lift_to_drag_ratio.formula,
    Phybook.glide_ratio.formula]⟩

end Phybook.paper_plane_glide_distance
