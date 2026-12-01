module

public import physics.waves_and_acoustics.vibration.vibration_energy.Formula

public section

namespace Phybook.vibration_energy

/-- At the farthest point, kinetic energy is zero. -/
theorem proof : statement := by
  rintro E k A m K U ⟨h1, h2, h3⟩
  simp only [Phybook.kinetic_energy.formula, Phybook.spring_potential_energy.formula] at *
  unfold formula
  rw [h3, h1, h2]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (E k A m K U : ℝ), assumptions E k A m K U := by
  exact ⟨1 / 2, 1, 1, 1, 0, 1 / 2, by norm_num [assumptions,
    Phybook.kinetic_energy.formula,
    Phybook.spring_potential_energy.formula]⟩

end Phybook.vibration_energy
