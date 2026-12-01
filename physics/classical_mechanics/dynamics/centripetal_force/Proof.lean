module

public import physics.classical_mechanics.dynamics.centripetal_force.Formula

public section

namespace Phybook.centripetal_force

/-- Put centripetal acceleration into Newton's second law. -/
theorem proof : statement := by
  rintro F_c m v r a_c ⟨_, _, h1, h2⟩
  unfold Phybook.centripetal_acceleration.formula at h1
  unfold Phybook.newton_second_law.formula at h2
  unfold formula
  rw [h2, h1]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (F_c m v r a_c : ℝ), assumptions F_c m v r a_c := by
  exact ⟨1, 1, 1, 1, 1, by norm_num [assumptions, Phybook.centripetal_acceleration.formula,
    Phybook.newton_second_law.formula]⟩

end Phybook.centripetal_force
