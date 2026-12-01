module

public import physics.classical_mechanics.oscillations.coupled_oscillators.Formula

public section

namespace Phybook.coupled_oscillators

/-- Solve each mode's force balance for its angular frequency. -/
theorem proof : statement := by
  rintro ω_1 ω_2 k m k_c A ⟨hm, hA, h1, h2, e1, e2⟩
  have f1 := mul_right_cancel₀ hA.ne' e1
  have f2 := mul_right_cancel₀ hA.ne' e2
  refine ⟨?_, ?_⟩
  · rw [f1, mul_div_cancel_left₀ _ hm.ne', Real.sqrt_sq h1]
  · rw [f2, mul_div_cancel_left₀ _ hm.ne', Real.sqrt_sq h2]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (ω_1 ω_2 k m k_c A : ℝ), assumptions ω_1 ω_2 k m k_c A := by
  exact ⟨1, 1, 1, 1, 0, 1, by norm_num [assumptions]⟩

end Phybook.coupled_oscillators
