module

public import physics.materials_and_solid_mechanics.wear_and_lubrication.petrov_bearing_torque.Formula

public section

namespace Phybook.petrov_bearing_torque

/-- The shear stress on the shaft's surface gives a force, and that force gives a torque. -/
theorem proof : statement := by
  rintro τ_b μ r b ω c τ v F θ ⟨hr, hb, hc, hθ, h1, h2, h3, h4⟩
  simp only [Phybook.tangential_speed.formula, Phybook.newton_viscosity.formula, Phybook.torque.formula] at *
  unfold formula
  rw [h4, hθ, Real.sin_pi_div_two, h3, h2, h1]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (τ_b μ r b ω c τ v F θ : ℝ), assumptions τ_b μ r b ω c τ v F θ := by
  exact ⟨0, 1, 1, 1, 0, 1, 0, 0, 0, Real.pi / 2, by norm_num [assumptions,
    Phybook.tangential_speed.formula, Phybook.newton_viscosity.formula, Phybook.torque.formula]⟩

end Phybook.petrov_bearing_torque
