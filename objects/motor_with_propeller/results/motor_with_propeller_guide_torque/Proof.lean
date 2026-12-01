module

public import objects.motor_with_propeller.results.motor_with_propeller_guide_torque.Formula

public section

namespace Phybook.motor_with_propeller_guide_torque

/-- The torques on the spinning parts balance, and so do the torques on the motor body. -/
theorem proof : statement := by
  rintro τ_g Q τ_m I_r α_r I_b α_b ⟨_, _, hr, hb, h1, h2⟩
  unfold Phybook.rotational_second_law.formula at h1 h2
  unfold formula
  rw [hr] at h1
  rw [hb] at h2
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (τ_g Q τ_m I_r α_r I_b α_b : ℝ), assumptions τ_g Q τ_m I_r α_r I_b α_b := by
  exact ⟨1, 1, 1, 1, 0, 1, 0, by norm_num [assumptions,
    Phybook.rotational_second_law.formula]⟩

end Phybook.motor_with_propeller_guide_torque
