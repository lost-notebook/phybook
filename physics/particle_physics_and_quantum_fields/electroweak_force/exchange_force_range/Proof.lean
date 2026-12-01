module

public import physics.particle_physics_and_quantum_fields.electroweak_force.exchange_force_range.Formula

public section

namespace Phybook.exchange_force_range

/-- Multiply the estimated time by the speed of light. -/
theorem proof : statement := by
  rintro d ħ m c_0 E Δt ⟨hm, hc, h1, h2, h3⟩
  simp only [Phybook.relativistic_energy.formula] at *
  unfold formula
  rw [h3, h2, h1]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (d ħ m c_0 E Δt : ℝ), assumptions d ħ m c_0 E Δt := by
  exact ⟨1, 1, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.relativistic_energy.formula]⟩

end Phybook.exchange_force_range
