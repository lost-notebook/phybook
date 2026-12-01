module

public import physics.fluid_dynamics.rotor_momentum_theory.ideal_hover_power.Formula

public section

namespace Phybook.ideal_hover_power

/-- Put the hover air speed into the ideal power formula. -/
theorem proof : statement := by
  rintro P T ρ A v_i ⟨_, _, _, h1, h2⟩
  unfold Phybook.rotor_disk_power.formula at h1
  unfold Phybook.hover_air_speed.formula at h2
  unfold formula
  rw [h1, h2]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (P T ρ A v_i : ℝ), assumptions P T ρ A v_i := by
  exact ⟨2, 2, 1, 1, 1, by norm_num [assumptions, Phybook.rotor_disk_power.formula,
    Phybook.hover_air_speed.formula]⟩

end Phybook.ideal_hover_power
