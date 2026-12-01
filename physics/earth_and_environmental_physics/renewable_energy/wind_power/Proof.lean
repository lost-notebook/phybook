module

public import physics.earth_and_environmental_physics.renewable_energy.wind_power.Formula

public section

namespace Phybook.wind_power

/-- Each second, this mass of air carries its kinetic energy through the area. -/
theorem proof : statement := by
  rintro P_w ρ A v m_dot ⟨_, _, h1, h2⟩
  simp only [Phybook.mass_flow_rate.formula, Phybook.kinetic_energy.formula] at *
  unfold formula
  rw [h2, h1]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (P_w ρ A v m_dot : ℝ), assumptions P_w ρ A v m_dot := by
  exact ⟨1 / 2, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.mass_flow_rate.formula,
    Phybook.kinetic_energy.formula]⟩

end Phybook.wind_power
