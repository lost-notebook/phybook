module

public import objects.motor_with_propeller.results.motor_with_propeller_hover_condition.Formula

public section

namespace Phybook.motor_with_propeller_hover_condition

/-- With no acceleration, Newton's second law says the two forces balance. -/
theorem proof : statement := by
  rintro T W m a ⟨_, ha, h⟩
  unfold Phybook.newton_second_law.formula at h
  unfold formula
  rw [ha] at h
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (T W m a : ℝ), assumptions T W m a := by
  exact ⟨10, 10, 1, 0, by norm_num [assumptions, Phybook.newton_second_law.formula]⟩

end Phybook.motor_with_propeller_hover_condition
