module

public import physics.materials_and_solid_mechanics.thermal_expansion.thermal_stress.Formula

public section

namespace Phybook.thermal_stress

/-- The thermal and elastic strains cancel. -/
theorem proof : statement := by
  rintro σ E α ΔT ε ΔL L_0 ε_T ⟨hL, h1, h2, h3, h4⟩
  simp only [Phybook.linear_thermal_expansion.formula, Phybook.normal_strain.formula, Phybook.youngs_modulus.formula] at *
  have e : ε_T = α * ΔT := by
    rw [h2, h1]
    field_simp
  have e2 : ε = -(α * ΔT) := by linarith
  unfold formula
  rw [h4, e2]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (σ E α ΔT ε ΔL L_0 ε_T : ℝ), assumptions σ E α ΔT ε ΔL L_0 ε_T := by
  exact ⟨0, 1, 0, 0, 0, 0, 1, 0, by norm_num [assumptions,
    Phybook.linear_thermal_expansion.formula,
    Phybook.normal_strain.formula,
    Phybook.youngs_modulus.formula]⟩

end Phybook.thermal_stress
