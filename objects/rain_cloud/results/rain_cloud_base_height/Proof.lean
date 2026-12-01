module

public import objects.rain_cloud.results.rain_cloud_base_height.Formula

public section

namespace Phybook.rain_cloud_base_height

/-- Divide the temperature drop by the cooling per metre. -/
theorem proof : statement := by
  rintro h T_0 T_b Γ g c_p ⟨hg, hc, h1, h2⟩
  simp only [Phybook.dry_lapse_rate.formula] at *
  have hΓ : Γ ≠ 0 := by
    rw [h1]
    positivity
  unfold formula
  rw [h2]
  field_simp
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (h T_0 T_b Γ g c_p : ℝ), assumptions h T_0 T_b Γ g c_p := by
  exact ⟨0, 1, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.dry_lapse_rate.formula]⟩

end Phybook.rain_cloud_base_height
