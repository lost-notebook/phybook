module

public import physics.biophysics.body_mechanics.ground_reaction_force.Formula

public section

namespace Phybook.ground_reaction_force

/-- The ground's push and weight together give the acceleration. -/
theorem proof : statement := by
  rintro N_g m g a W ⟨_, _, h1, h2⟩
  simp only [Phybook.weight.formula, Phybook.newton_second_law.formula] at *
  unfold formula
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (N_g m g a W : ℝ), assumptions N_g m g a W := by
  exact ⟨1, 1, 1, 0, 1, by norm_num [assumptions,
    Phybook.weight.formula,
    Phybook.newton_second_law.formula]⟩

end Phybook.ground_reaction_force
