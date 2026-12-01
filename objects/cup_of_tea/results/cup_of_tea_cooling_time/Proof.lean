module

public import objects.cup_of_tea.results.cup_of_tea_cooling_time.Formula

public section

namespace Phybook.cup_of_tea_cooling_time

/-- Rearrange the cooling formula, then take the natural logarithm. -/
theorem proof : statement := by
  rintro t m c h A T_0 T_f T ⟨hm, hc, hh, hA, hT, hT0, h1⟩
  unfold Phybook.newton_cooling.formula at h1
  have hd : 0 < T - T_f := sub_pos.mpr hT
  have hd0 : 0 < T_0 - T_f := by linarith
  have h2 : (T_0 - T_f) / (T - T_f) = Real.exp (t * h * A / (m * c)) := by
    have e : T - T_f = (T_0 - T_f) * Real.exp (-t * h * A / (m * c)) := by linarith
    have hx : -t * h * A / (m * c) = -(t * h * A / (m * c)) := by ring
    rw [e, hx, Real.exp_neg]
    field_simp
  unfold formula
  rw [h2, Real.log_exp]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (t m c h A T_0 T_f T : ℝ), assumptions t m c h A T_0 T_f T := by
  exact ⟨0, 1, 1, 1, 1, 1, 0, 1, by norm_num [assumptions, Phybook.newton_cooling.formula]⟩

end Phybook.cup_of_tea_cooling_time
