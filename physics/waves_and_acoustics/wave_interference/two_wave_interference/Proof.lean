module

public import physics.waves_and_acoustics.wave_interference.two_wave_interference.Formula

public section

namespace Phybook.two_wave_interference

/-- Compare the two waves and their sum at the sum's peak. -/
theorem proof : statement := by
  rintro A_r A φ y ⟨h1, h2⟩
  simp only [Phybook.wave_superposition.formula] at *
  have e1 := h1 (Real.pi / 2 - φ / 2)
  have e2 := h2 (Real.pi / 2 - φ / 2)
  have a1 : Real.pi / 2 - φ / 2 + φ = φ / 2 + Real.pi / 2 := by ring
  have a2 : Real.pi / 2 - φ / 2 + φ / 2 = Real.pi / 2 := by ring
  rw [a1, Real.sin_pi_div_two_sub, Real.sin_add_pi_div_two] at e1
  rw [a2, Real.sin_pi_div_two] at e2
  unfold formula
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (A_r A φ : ℝ) (y : ℝ → ℝ), assumptions A_r A φ y := by
  refine ⟨2, 1, 0, fun s => 2 * Real.sin s, fun s => ?_, fun s => by simp⟩
  simp only [Phybook.wave_superposition.formula, add_zero]
  ring

end Phybook.two_wave_interference
