module

public import objects.drone.results.drone_hover_power.Formula

public section

namespace Phybook.drone_hover_power

/-- Add the ideal power of four matching propellers. -/
theorem proof : statement := by
  rintro P W ρ A T_r P_r ⟨_, _, _, h1, h2, h3⟩
  simp only [Phybook.drone_rotor_thrust.formula, Phybook.ideal_hover_power.formula] at *
  have e : W / 4 / (2 * ρ * A) = W / (8 * ρ * A) := by
    field_simp
    ring
  unfold formula
  rw [h3, h2, h1, e]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (P W ρ A T_r P_r : ℝ), assumptions P W ρ A T_r P_r := by
  exact ⟨4 * (2 * Real.sqrt (2 / (2 * 1 * 1))), 8, 1, 1, 2, _, by norm_num, one_pos, one_pos,
    by norm_num [Phybook.drone_rotor_thrust.formula], rfl, rfl⟩

end Phybook.drone_hover_power
