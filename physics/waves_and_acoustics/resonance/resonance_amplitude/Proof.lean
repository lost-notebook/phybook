module

public import physics.waves_and_acoustics.resonance.resonance_amplitude.Formula

public section

namespace Phybook.resonance_amplitude

/-- The spring and mass terms cancel, so only damping is left. -/
theorem proof : statement := by
  rintro A F_0 b ω_0 k m ⟨hb, hw, h1, h2⟩
  simp only [Phybook.forced_amplitude.formula] at *
  unfold formula
  rw [h2, h1, sub_self]
  rw [zero_pow two_ne_zero, zero_add, Real.sqrt_sq (by positivity)]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (A F_0 b ω_0 k m : ℝ), assumptions A F_0 b ω_0 k m := by
  exact ⟨1, 1, 1, 1, 1, 1, by norm_num [assumptions, Phybook.forced_amplitude.formula]⟩

end Phybook.resonance_amplitude
