module

public import physics.particle_physics_and_quantum_fields.symmetries.translation_symmetry.Formula

public section

namespace Phybook.translation_symmetry

/-- Momentum has no rate of change, so it stays the same. -/
theorem proof : statement := by
  rintro p_1 p_2 t₁ t₂ p L_x ⟨h1, h2, rfl, rfl⟩
  exact is_const_of_deriv_eq_zero (fun t => (h1 t).differentiableAt)
    (fun t => by rw [(h1 t).deriv, h2 t]) t₁ t₂

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (p_1 p_2 t₁ t₂ : ℝ) (p L_x : ℝ → ℝ), assumptions p_1 p_2 t₁ t₂ p L_x := by
  exact ⟨0, 0, 0, 0, fun _ => 0, fun _ => 0, fun t => hasDerivAt_const t 0, fun _ => rfl, rfl, rfl⟩

end Phybook.translation_symmetry
