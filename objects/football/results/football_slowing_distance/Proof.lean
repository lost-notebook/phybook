module

public import objects.football.results.football_slowing_distance.Formula

public section

namespace Phybook.football_slowing_distance

/-- Rearrange the speed formula, then take the natural logarithm. -/
theorem proof : statement := by
  rintro x B ρ v_0 v ⟨hB, hρ, hv, h⟩
  simp only [Phybook.drag_speed_loss.formula] at *
  have he : v_0 / v = Real.exp (ρ * x / (2 * B)) := by
    have hx : -ρ * x / (2 * B) = -(ρ * x / (2 * B)) := by ring
    rw [h, hx, Real.exp_neg]
    field_simp
  unfold formula
  rw [he, Real.log_exp]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (x B ρ v_0 v : ℝ), assumptions x B ρ v_0 v := by
  exact ⟨0, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.drag_speed_loss.formula]⟩

end Phybook.football_slowing_distance
