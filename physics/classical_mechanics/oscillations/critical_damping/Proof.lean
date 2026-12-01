module

public import physics.classical_mechanics.oscillations.critical_damping.Formula

public section

namespace Phybook.critical_damping

/-- Take the positive square root of the critical damping condition. -/
theorem proof : statement := by
  rintro b_c m k ⟨_, _, hb, h⟩
  have h1 : m * k = (b_c / 2) ^ 2 := by
    rw [div_pow, h]
    ring
  unfold formula
  rw [h1, Real.sqrt_sq (by positivity)]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (b_c m k : ℝ), assumptions b_c m k := by
  exact ⟨2, 1, 1, by norm_num [assumptions]⟩

end Phybook.critical_damping
