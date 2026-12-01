module

public import physics.materials_and_solid_mechanics.diffusion.fick_second_law.Formula

public section

namespace Phybook.fick_second_law

/-- Concentration changes when different amounts flow in and out. -/
theorem proof : statement := by
  rintro c_t D c_xx x J_x J c_x ⟨_, h1, h2, h3, h4⟩
  have e : J = fun z => -D * c_x z := funext h1
  rw [e] at h3
  unfold formula
  rw [h4, h3.unique (h2.const_mul (-D))]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (c_t : ℝ) (D : ℝ) (c_xx : ℝ) (x J_x : ℝ) (J c_x : ℝ → ℝ), assumptions c_t D c_xx x J_x J c_x := by
  refine ⟨0, 1, 0, 0, 0, fun _ => 0, fun _ => 0, one_pos, fun _ => ?_, hasDerivAt_const _ _,
    hasDerivAt_const _ _, ?_⟩
  · simp [Phybook.fick_first_law.formula]
  · simp

end Phybook.fick_second_law
