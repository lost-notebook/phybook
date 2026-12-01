module

public import physics.fluid_dynamics.buoyancy.buoyant_force.Formula

public section

namespace Phybook.buoyant_force

/-- Subtract the downward pressure force on the top from the upward one on the bottom. -/
theorem proof : statement := by
  rintro F_b ρ V g A h d p_0 p_t p_b F_t F_u ⟨hA, _, _, hV, h1, h2, h3, h4, h5⟩
  unfold Phybook.hydrostatic_pressure.formula at h1 h2
  unfold Phybook.fluid_pressure.formula at h3 h4
  have e1 : F_t = p_t * A := by rw [h3]; field_simp
  have e2 : F_u = p_b * A := by rw [h4]; field_simp
  unfold formula
  rw [h5, e1, e2, h1, h2, hV]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (F_b ρ V g A h d p_0 p_t p_b F_t F_u : ℝ), assumptions F_b ρ V g A h d p_0 p_t p_b F_t F_u := by
  exact ⟨1, 1, 1, 1, 1, 1, 0, 0, 0, 1, 0, 1, by norm_num [assumptions,
    Phybook.hydrostatic_pressure.formula, Phybook.fluid_pressure.formula]⟩

end Phybook.buoyant_force
