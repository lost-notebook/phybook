module

public import physics.fluid_dynamics.rotor_momentum_theory.hover_air_speed.Formula

public section

namespace Phybook.hover_air_speed

/-- Rearrange the hover thrust formula. The air speed isn't negative, so it's the positive square root. -/
theorem proof : statement := by
  rintro v_i T ρ A ⟨_, hρ, hA, hv, h⟩
  unfold Phybook.hover_thrust.formula at h
  unfold formula
  rw [h, show 2 * ρ * A * v_i ^ 2 / (2 * ρ * A) = v_i ^ 2 by field_simp, Real.sqrt_sq hv]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (v_i T ρ A : ℝ), assumptions v_i T ρ A := by
  exact ⟨1, 2, 1, 1, by norm_num [assumptions, Phybook.hover_thrust.formula]⟩

end Phybook.hover_air_speed
