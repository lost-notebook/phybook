module

public import physics.relativity.relativistic_gravity.gravitational_redshift.Formula

public section

namespace Phybook.gravitational_redshift

/-- Light's energy is proportional to how often its waves arrive, and clocks near the body run slow. -/
theorem proof : statement := by
  rintro E_inf E_R G M R c_0 Δτ Δt R_s ⟨ht, h1, h2, h3⟩
  unfold Phybook.gravitational_time_dilation.formula at h1
  unfold Phybook.schwarzschild_radius.formula at h2
  have e : 2 * G * M / c_0 ^ 2 / R = 2 * G * M / (R * c_0 ^ 2) := by
    rw [div_div, mul_comm (c_0 ^ 2) R]
  unfold formula
  apply mul_right_cancel₀ ht.ne'
  rw [h3, h1, h2, e]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (E_inf E_R G M R c_0 Δτ Δt R_s : ℝ), assumptions E_inf E_R G M R c_0 Δτ Δt R_s := by
  exact ⟨1, 1, 0, 1, 1, 1, 1, 1, 0, by norm_num [assumptions,
    Phybook.gravitational_time_dilation.formula, Phybook.schwarzschild_radius.formula]⟩

end Phybook.gravitational_redshift
