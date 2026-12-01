module

public import physics.fluid_dynamics.fluid_flow.continuity_equation.Formula

public section

namespace Phybook.continuity_equation

/-- The mass flow rate and density are the same at both points. -/
theorem proof : statement := by
  rintro A_1 v_1 A_2 v_2 ρ m_dot ⟨hρ, h1, h2⟩
  unfold Phybook.mass_flow_rate.formula at h1 h2
  unfold formula
  apply mul_left_cancel₀ hρ.ne'
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (A_1 v_1 A_2 v_2 ρ m_dot : ℝ), assumptions A_1 v_1 A_2 v_2 ρ m_dot := by
  exact ⟨1, 1, 1, 1, 1, 1, by norm_num [assumptions, Phybook.mass_flow_rate.formula]⟩

end Phybook.continuity_equation
