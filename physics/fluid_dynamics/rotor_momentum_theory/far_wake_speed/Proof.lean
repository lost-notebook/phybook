module

public import physics.fluid_dynamics.rotor_momentum_theory.far_wake_speed.Formula

public section

namespace Phybook.far_wake_speed

/-- Combine the momentum and energy balances, then divide by the thrust, which isn't zero. -/
theorem proof : statement := by
  rintro T m_dot w v_i ⟨hT, h1, h2⟩
  unfold Phybook.rotor_momentum_balance.formula at h1
  unfold Phybook.rotor_energy_balance.formula at h2
  unfold formula
  have h : T * (w - 2 * v_i) = 0 := by linear_combination w * h1 - 2 * h2
  rcases mul_eq_zero.mp h with h | h
  · exact absurd h hT.ne'
  · linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (T m_dot w v_i : ℝ), assumptions T m_dot w v_i := by
  exact ⟨2, 1, 2, 1, by norm_num [assumptions, Phybook.rotor_momentum_balance.formula,
    Phybook.rotor_energy_balance.formula]⟩

end Phybook.far_wake_speed
