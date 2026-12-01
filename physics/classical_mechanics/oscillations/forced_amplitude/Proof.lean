module

public import physics.classical_mechanics.oscillations.forced_amplitude.Formula

public section

namespace Phybook.forced_amplitude

/-- The driving force is the movement times the size of the complex value. -/
theorem proof : statement := by
  rintro A F_0 k m ω b ⟨_, hb, hω, h⟩
  have hp : 0 < (k - m * ω ^ 2) ^ 2 + (b * ω) ^ 2 := by
    have : 0 < (b * ω) ^ 2 := by positivity
    nlinarith [sq_nonneg (k - m * ω ^ 2)]
  have hn : ‖(⟨k - m * ω ^ 2, b * ω⟩ : ℂ)‖ =
      Real.sqrt ((k - m * ω ^ 2) ^ 2 + (b * ω) ^ 2) := by
    rw [Complex.norm_def, Complex.normSq_mk]
    congr 1
    ring
  unfold formula
  rw [eq_div_iff (Real.sqrt_pos.mpr hp).ne', ← hn, h]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (A F_0 k m ω b : ℝ), assumptions A F_0 k m ω b := by
  exact ⟨0, 0, 1, 1, 1, 1, by norm_num [assumptions]⟩

end Phybook.forced_amplitude
