module

public import physics.optics.lenses_and_mirrors.lensmaker_equation.Formula

public section

namespace Phybook.lensmaker_equation

/-- Add the bending at both surfaces. -/
theorem proof : statement := by
  rintro f n R_1 R_2 s ⟨_, _, _, _, h1, h2⟩
  unfold formula
  have h3 : 1 / f = (n - 1) / R_1 + (1 - n) / R_2 := by rw [← h1, ← h2]; ring
  rw [h3]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (f n R_1 R_2 s : ℝ), assumptions f n R_1 R_2 s := by
  exact ⟨1 / 2, 2, 1, -1, 2, by norm_num [assumptions]⟩

end Phybook.lensmaker_equation
