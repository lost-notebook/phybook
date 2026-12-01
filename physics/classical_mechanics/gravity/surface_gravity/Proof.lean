module

public import physics.classical_mechanics.gravity.surface_gravity.Formula

public section

namespace Phybook.surface_gravity

/-- Weight is the pull of gravity. The falling object's mass cancels out. -/
theorem proof : statement := by
  rintro g G M r m W ⟨hm, hr, h1, h2⟩
  unfold Phybook.weight.formula at h1
  unfold Phybook.universal_gravitation.formula at h2
  unfold formula
  apply mul_left_cancel₀ hm.ne'
  rw [← h1, h2]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (g G M r m W : ℝ), assumptions g G M r m W := by
  exact ⟨1, 1, 1, 1, 1, 1, by norm_num [assumptions, Phybook.weight.formula,
    Phybook.universal_gravitation.formula]⟩

end Phybook.surface_gravity
