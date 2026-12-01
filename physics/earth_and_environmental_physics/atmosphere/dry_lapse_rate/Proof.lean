module

public import physics.earth_and_environmental_physics.atmosphere.dry_lapse_rate.Formula

public section

namespace Phybook.dry_lapse_rate

/-- Combine the energy and pressure balances. -/
theorem proof : statement := by
  rintro Γ g c_p ρ dT_dz dp_dz ⟨hρ, hc, h1, h2, h3⟩
  have h4 : c_p * dT_dz = -g := by
    rw [h1, h2]
    field_simp
  unfold formula
  rw [eq_div_iff hc.ne', h3]
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (Γ g c_p ρ dT_dz dp_dz : ℝ), assumptions Γ g c_p ρ dT_dz dp_dz := by
  exact ⟨1, 1, 1, 1, -1, -1, by norm_num [assumptions]⟩

end Phybook.dry_lapse_rate
