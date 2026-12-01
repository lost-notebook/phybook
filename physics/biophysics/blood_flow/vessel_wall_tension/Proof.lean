module

public import physics.biophysics.blood_flow.vessel_wall_tension.Formula

public section

namespace Phybook.vessel_wall_tension

/-- Tension at the two cut edges balances pressure on half of the vessel. -/
theorem proof : statement := by
  rintro T_w p r L F_p ⟨hL, hr, h1, h2⟩
  simp only [Phybook.fluid_pressure.formula, Phybook.force_equilibrium.formula] at *
  simp [Fin.sum_univ_succ] at h2
  have hF : F_p = p * (2 * r * L) := by
    rw [h1]
    field_simp
  unfold formula
  apply mul_left_cancel₀ hL.ne'
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (T_w p r L F_p : ℝ), assumptions T_w p r L F_p := by
  exact ⟨1, 1, 1, 1, 2, by norm_num [assumptions, Phybook.fluid_pressure.formula,
    Phybook.force_equilibrium.formula, Fin.sum_univ_succ]⟩

end Phybook.vessel_wall_tension
