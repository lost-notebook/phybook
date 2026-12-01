module

public import physics.classical_mechanics.forces.ground_support.Formula

public section

namespace Phybook.ground_support

/-- With zero acceleration, the forces in Newton's second law must balance. -/
theorem proof : statement := by
  rintro N W T m a ⟨_, _, _, ha, h⟩
  unfold Phybook.newton_second_law.formula at h
  unfold formula
  rw [ha] at h
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (N W T m a : ℝ), assumptions N W T m a := by
  exact ⟨6, 10, 4, 1, 0, by norm_num [assumptions, Phybook.newton_second_law.formula]⟩

end Phybook.ground_support
