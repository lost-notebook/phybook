module

public import physics.fluid_dynamics.fluid_flow.bernoulli_equation.Formula

public section

namespace Phybook.bernoulli_equation

/-- The work done by pressure and gravity changes the kinetic energy of a small volume of fluid. -/
theorem proof : statement := by
  rintro p_1 ρ v_1 g y_1 p_2 v_2 y_2 m V W_net W_g K_1 K_2 U_1 U_2
    ⟨hV, _, h1, h2, h3, h4, h5, h6, h7, h8⟩
  unfold Phybook.mass_density.formula at h1
  unfold Phybook.work_energy_theorem.formula at h3
  unfold Phybook.conservative_work.formula at h4
  unfold Phybook.kinetic_energy.formula at h5 h6
  unfold Phybook.gravitational_potential_energy.formula at h7 h8
  have hm : m = ρ * V := by rw [h1]; field_simp
  rw [hm] at h5 h6 h7 h8
  unfold formula
  apply mul_left_cancel₀ hV.ne'
  linear_combination -h2 + h3 - h4 + h6 - h5 + h8 - h7

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (p_1 ρ v_1 g y_1 p_2 v_2 y_2 m V W_net W_g K_1 K_2 U_1 U_2 : ℝ), assumptions p_1 ρ v_1 g y_1 p_2 v_2 y_2 m V W_net W_g K_1 K_2 U_1 U_2 := by
  refine ⟨1, 1, 0, 1, 0, 1, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, ?_⟩
  norm_num [assumptions, Phybook.mass_density.formula, Phybook.work_energy_theorem.formula,
    Phybook.conservative_work.formula, Phybook.kinetic_energy.formula,
    Phybook.gravitational_potential_energy.formula]

end Phybook.bernoulli_equation
