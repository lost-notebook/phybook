module

public import physics.fluid_dynamics.jet_and_rocket_propulsion.propulsive_efficiency.Formula

public section

namespace Phybook.propulsive_efficiency

/-- Divide the useful power by the kinetic energy added each second. -/
theorem proof : statement := by
  rintro η_p v_e v_0 F m p A P_u P_a ⟨hm, h0, hlt, h1, h2, h3, h4⟩
  simp only [Phybook.general_thrust.formula, Phybook.mechanical_power.formula] at *
  have hd : v_e - v_0 ≠ 0 := by linarith
  have hs : v_e + v_0 ≠ 0 := by linarith
  have hf : F = m * (v_e - v_0) := by
    rw [h1]
    ring
  have ha : P_a = m * (v_e - v_0) * (v_e + v_0) / 2 := by
    rw [h3]
    ring
  have hr : 1 + v_e / v_0 = (v_e + v_0) / v_0 := by
    field_simp
    ring
  unfold formula
  rw [h4, h2, hf, ha, hr]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (η_p v_e v_0 F m p A P_u P_a : ℝ), assumptions η_p v_e v_0 F m p A P_u P_a := by
  exact ⟨2 / 3, 2, 1, 1, 1, 0, 0, 1, 3 / 2, by norm_num [assumptions,
    Phybook.general_thrust.formula, Phybook.mechanical_power.formula]⟩

end Phybook.propulsive_efficiency
