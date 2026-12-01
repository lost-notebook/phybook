module

public import physics.fluid_dynamics.rotor_momentum_theory.hover_thrust.Formula

public section

namespace Phybook.hover_thrust

/-- Put the mass flow rate and far wake speed into the momentum balance. -/
theorem proof : statement := by
  rintro T ρ A v_i m_dot w ⟨_, _, _, h1, h2, h3⟩
  unfold Phybook.mass_flow_rate.formula at h1
  unfold Phybook.rotor_momentum_balance.formula at h2
  unfold Phybook.far_wake_speed.formula at h3
  unfold formula
  rw [h2, h1, h3]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (T ρ A v_i m_dot w : ℝ), assumptions T ρ A v_i m_dot w := by
  exact ⟨2, 1, 1, 1, 1, 2, by norm_num [assumptions, Phybook.mass_flow_rate.formula,
    Phybook.rotor_momentum_balance.formula, Phybook.far_wake_speed.formula]⟩

end Phybook.hover_thrust
