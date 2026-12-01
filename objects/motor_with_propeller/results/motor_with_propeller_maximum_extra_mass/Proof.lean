module

public import objects.motor_with_propeller.results.motor_with_propeller_maximum_extra_mass.Formula

public section

namespace Phybook.motor_with_propeller_maximum_extra_mass

/-- At the limit, maximum thrust equals the total weight. The total weight grows with the extra mass,
so any smaller load can also be lifted and any larger one can't. -/
theorem proof : statement := by
  rintro x_max T_max g m_unit W ⟨hg, _, _, h1, h2⟩
  unfold Phybook.motor_with_propeller_hover_condition.formula at h1
  unfold Phybook.weight.formula at h2
  unfold formula
  have h : T_max = (m_unit + x_max) * g := h1.trans h2
  refine ⟨?_, fun x _ => ⟨fun hx => ?_, fun hx => ?_⟩⟩
  · rw [h]
    field_simp
    ring
  · rw [h] at hx
    linarith [le_of_mul_le_mul_right hx hg]
  · rw [h]
    exact mul_le_mul_of_nonneg_right (by linarith) hg.le

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (x_max T_max g m_unit W : ℝ), assumptions x_max T_max g m_unit W := by
  exact ⟨1, 20, 10, 1, 20, by norm_num [assumptions,
    Phybook.motor_with_propeller_hover_condition.formula, Phybook.weight.formula]⟩

end Phybook.motor_with_propeller_maximum_extra_mass
