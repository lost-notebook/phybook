module

public import physics.earth_and_environmental_physics.gravity_and_isostasy.airy_isostatic_root.Formula

public section

namespace Phybook.airy_isostatic_root

/-- The pressure below the mountain and its root equals the pressure at the same depth nearby. -/
theorem proof : statement := by
  rintro H h ρ_c ρ_m g T p_1 p_m p_2 ⟨hg, hρ, h1, h2, h3, h4⟩
  unfold Phybook.hydrostatic_pressure.formula at h1 h2 h3
  have key : g * (ρ_c * h - H * (ρ_m - ρ_c)) = 0 := by linear_combination -h1 + h2 + h3 + h4
  have k2 := (mul_eq_zero.mp key).resolve_left hg.ne'
  unfold formula
  rw [eq_div_iff (sub_ne_zero.mpr (ne_of_gt hρ))]
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (H h ρ_c ρ_m g T p_1 p_m p_2 : ℝ), assumptions H h ρ_c ρ_m g T p_1 p_m p_2 := by
  exact ⟨1, 1, 1, 2, 1, 0, 2, 0, 2, by norm_num [assumptions, Phybook.hydrostatic_pressure.formula]⟩

end Phybook.airy_isostatic_root
