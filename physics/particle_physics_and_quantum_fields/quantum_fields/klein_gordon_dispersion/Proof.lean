module

public import physics.particle_physics_and_quantum_fields.quantum_fields.klein_gordon_dispersion.Formula

public section

namespace Phybook.klein_gordon_dispersion

/-- Replace energy with frequency and momentum with wave number. -/
theorem proof : statement := by
  rintro ω c_0 k m ħ E p ⟨hh, h1, h2, h3⟩
  simp only [Phybook.energy_momentum_relation.formula] at *
  rw [h1, h2] at h3
  unfold formula
  apply mul_left_cancel₀ (pow_pos hh 2).ne'
  field_simp
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (ω c_0 k m ħ E p : ℝ), assumptions ω c_0 k m ħ E p := by
  exact ⟨1, 1, 1, 0, 1, 1, 1, by norm_num [assumptions,
    Phybook.energy_momentum_relation.formula]⟩

end Phybook.klein_gordon_dispersion
