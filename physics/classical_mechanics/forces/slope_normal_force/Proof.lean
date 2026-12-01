module

public import physics.classical_mechanics.forces.slope_normal_force.Formula

public section

namespace Phybook.slope_normal_force

/-- There's no acceleration at right angles to the slope, so those forces balance. -/
theorem proof : statement := by
  rintro N W θ W_par W_perp m a ⟨_, ha, _, ⟨_, h1⟩, h2⟩
  unfold Phybook.newton_second_law.formula at h2
  unfold formula
  rw [ha] at h2
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (N W θ W_par W_perp m a : ℝ), assumptions N W θ W_par W_perp m a := by
  exact ⟨1, 1, 0, 0, 1, 1, 0, by norm_num [assumptions, Phybook.weight_on_slope.formula,
    Phybook.newton_second_law.formula]⟩

end Phybook.slope_normal_force
