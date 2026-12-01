module

public import physics.electromagnetism.circuits.rlc_impedance.Formula

public section

namespace Phybook.rlc_impedance

/-- The size of a complex number comes from its real and imaginary parts. -/
theorem proof : statement := by
  rintro Z R ω L C ⟨_, _, _, _, hZ⟩
  unfold formula
  rw [hZ, Complex.norm_def, Complex.normSq_mk]
  congr 1
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (Z R ω L C : ℝ), assumptions Z R ω L C := by
  exact ⟨_, 1, 1, 1, 1, one_pos, one_pos, one_pos, one_pos, rfl⟩

end Phybook.rlc_impedance
