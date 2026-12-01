module

public import objects.motor_with_propeller.results.motor_with_propeller_hover_power.Formula

public section

namespace Phybook.motor_with_propeller_hover_power

/-- In a steady hover, thrust equals weight, so use the weight in the ideal hover power formula. -/
theorem proof : statement := by
  rintro P W ρ A T ⟨_, _, _, h1, h2⟩
  unfold Phybook.motor_with_propeller_hover_condition.formula at h1
  unfold Phybook.ideal_hover_power.formula at h2
  unfold formula
  rw [h2, h1]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (P W ρ A T : ℝ), assumptions P W ρ A T := by
  exact ⟨2, 2, 1, 1, 2, by norm_num [assumptions,
    Phybook.motor_with_propeller_hover_condition.formula, Phybook.ideal_hover_power.formula]⟩

end Phybook.motor_with_propeller_hover_power
