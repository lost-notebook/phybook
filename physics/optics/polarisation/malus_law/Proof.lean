module

public import physics.optics.polarisation.malus_law.Formula

public section

namespace Phybook.malus_law

/-- Intensity depends on the square of the field. -/
theorem proof : statement := by
  rintro I I_0 θ E E_0 K ⟨_, h1, h2, h3⟩
  unfold formula
  rw [h2, h1, h3]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (I I_0 θ E E_0 K : ℝ), assumptions I I_0 θ E E_0 K := by
  exact ⟨1, 1, 0, 1, 1, 1, by norm_num [assumptions]⟩

end Phybook.malus_law
