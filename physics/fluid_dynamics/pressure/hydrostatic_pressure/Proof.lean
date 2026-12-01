module

public import physics.fluid_dynamics.pressure.hydrostatic_pressure.Formula

public section

namespace Phybook.hydrostatic_pressure

/-- Balance the pressure forces and weight on a still column of fluid. -/
theorem proof : statement := by
  rintro p p_0 ρ g h A V m W F F_0 a ⟨hA, hh, _, hV, ha, h1, h2, h3, h4, h5⟩
  unfold Phybook.mass_density.formula at h1
  unfold Phybook.weight.formula at h2
  unfold Phybook.fluid_pressure.formula at h3 h4
  unfold Phybook.newton_second_law.formula at h5
  have hF : F = F_0 + m * g := by
    rw [ha, h2] at h5
    linarith
  unfold formula
  rw [h3, h4, h1, hV, hF]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (p p_0 ρ g h A V m W F F_0 a : ℝ), assumptions p p_0 ρ g h A V m W F F_0 a := by
  exact ⟨2, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 0, by norm_num [assumptions,
    Phybook.mass_density.formula, Phybook.weight.formula, Phybook.fluid_pressure.formula,
    Phybook.newton_second_law.formula]⟩

end Phybook.hydrostatic_pressure
