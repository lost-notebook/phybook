module

public import physics.electromagnetism.magnetism.dipole_torque.Formula

public section

namespace Phybook.dipole_torque

/-- The two sides at right angles to the field feel equal and opposite forces, each with lever arm `b / 2 * sin(theta)`. -/
theorem proof : statement := by
  rintro τ m_d B θ N I a b F ⟨_, _, h1, h2, h3⟩
  unfold Phybook.magnetic_dipole_moment.formula at h1
  unfold Phybook.magnetic_force_on_wire.formula at h2
  unfold formula
  rw [h3, h2, h1, Real.sin_pi_div_two]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (τ m_d B θ N I a b F : ℝ), assumptions τ m_d B θ N I a b F := by
  exact ⟨0, 0, 0, 0, 0, 0, 1, 1, 0, by norm_num [assumptions,
    Phybook.magnetic_dipole_moment.formula, Phybook.magnetic_force_on_wire.formula]⟩

end Phybook.dipole_torque
