module

public import physics.fluid_dynamics.viscosity.poiseuille_flow.Formula

public section

namespace Phybook.poiseuille_flow

/-- Add up the flow through thin rings, using the assumed speed pattern. -/
theorem proof : statement := by
  rintro Q Δp R μ L v ⟨_, hμ, hL, hv, hQ⟩
  have h : (fun r : ℝ => v r * (2 * Real.pi * r)) = fun r : ℝ =>
      (2 * Real.pi * Δp / (4 * μ * L)) * (R ^ 2 * r - r ^ 3) := by
    funext r
    rw [hv]
    ring
  have hi : ∫ r in (0 : ℝ)..R, (R ^ 2 * r - r ^ 3) = R ^ 4 / 4 := by
    rw [intervalIntegral.integral_sub
      (by apply Continuous.intervalIntegrable; fun_prop)
      (by apply Continuous.intervalIntegrable; fun_prop),
      intervalIntegral.integral_const_mul, integral_id, integral_pow]
    norm_num
    ring
  unfold formula
  rw [hQ, h, intervalIntegral.integral_const_mul, hi]
  field_simp
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (Q Δp R μ L : ℝ) (v : ℝ → ℝ), assumptions Q Δp R μ L v := by
  exact ⟨_, 1, 1, 1, 1, _, one_pos, one_pos, one_pos, rfl, rfl⟩

end Phybook.poiseuille_flow
