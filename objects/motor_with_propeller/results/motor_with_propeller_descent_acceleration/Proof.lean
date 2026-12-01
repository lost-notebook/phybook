module

public import objects.motor_with_propeller.results.motor_with_propeller_descent_acceleration.Formula

public section

namespace Phybook.motor_with_propeller_descent_acceleration

/-- Divide the net force in Newton's second law by the mass. -/
theorem proof : statement := by
  rintro a T W F_d m ⟨hm, _, h⟩
  unfold Phybook.newton_second_law.formula at h
  unfold formula
  rw [h]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (a T W F_d m : ℝ), assumptions a T W F_d m := by
  exact ⟨0, 1, 2, 1, 1, by norm_num [assumptions, Phybook.newton_second_law.formula]⟩

end Phybook.motor_with_propeller_descent_acceleration
