module

public import physics.particle_physics_and_quantum_fields.particles_and_conservation_laws.center_of_mass_energy.Formula

public section

namespace Phybook.center_of_mass_energy

/-- The pair's invariant mass, with their momenta in opposite directions. -/
theorem proof : statement := by
  rintro W E_1 E_2 p_1 p_2 m_1 m_2 c_0 M E_t p_t ⟨hc, hX, hM, hW, hE, hp, e1, e2⟩
  unfold Phybook.invariant_mass.formula at hM
  unfold Phybook.energy_momentum_relation.formula at e1 e2
  have hc2 : c_0 ^ 2 ≠ 0 := by positivity
  unfold formula
  rw [hW, hM, div_mul_cancel₀ _ hc2, Real.sq_sqrt hX, hE, hp]
  linear_combination e1 + e2

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (W E_1 E_2 p_1 p_2 m_1 m_2 c_0 M E_t p_t : ℝ), assumptions W E_1 E_2 p_1 p_2 m_1 m_2 c_0 M E_t p_t := by
  exact ⟨0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, by norm_num [assumptions,
    Phybook.invariant_mass.formula, Phybook.energy_momentum_relation.formula]⟩

end Phybook.center_of_mass_energy
