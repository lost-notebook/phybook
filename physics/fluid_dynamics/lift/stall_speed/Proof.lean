module

public import physics.fluid_dynamics.lift.stall_speed.Formula

public section

namespace Phybook.stall_speed

/-- At the slowest level-flight speed, the largest possible lift balances weight. -/
theorem proof : statement := by
  rintro v_s W ρ S C_Lmax L m a ⟨hρ, hS, hC, _, hv, ha, h1, h2⟩
  unfold Phybook.lift_force.formula at h1
  unfold Phybook.newton_second_law.formula at h2
  have hW : W = C_Lmax * ρ * S * v_s ^ 2 / 2 := by
    rw [ha, h1] at h2
    linarith
  have h : 2 * W / (ρ * S * C_Lmax) = v_s ^ 2 := by
    rw [hW]
    field_simp
  unfold formula
  rw [h, Real.sqrt_sq hv]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (v_s W ρ S C_Lmax L m a : ℝ), assumptions v_s W ρ S C_Lmax L m a := by
  exact ⟨1, 1, 1, 1, 2, 1, 1, 0, by norm_num [assumptions, Phybook.lift_force.formula,
    Phybook.newton_second_law.formula]⟩

end Phybook.stall_speed
