module

public import physics.electromagnetism.circuits.parallel_resistors.Formula

public section

namespace Phybook.parallel_resistors

/-- Both resistors have the same voltage, and their currents add up. -/
theorem proof : statement := by
  rintro R_eq R_1 R_2 V i i_1 i_2 ⟨hR1, hR2, hR, hV, h1, h2, h3, h4⟩
  unfold Phybook.kirchhoff_current_law.formula at h1
  unfold Phybook.ohms_law.formula at h2 h3 h4
  simp [Fin.sum_univ_succ] at h1
  have e1 : i_1 = V / R_1 := by rw [h2]; field_simp
  have e2 : i_2 = V / R_2 := by rw [h3]; field_simp
  have e3 : i = V / R_eq := by rw [eq_div_iff hR.ne']; linarith
  unfold formula
  apply mul_left_cancel₀ hV.ne'
  have h5 : V / R_eq = V / R_1 + V / R_2 := by rw [← e1, ← e2, ← e3]; linarith
  calc V * (1 / R_eq) = V / R_eq := by ring
    _ = V / R_1 + V / R_2 := h5
    _ = V * (1 / R_1 + 1 / R_2) := by ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (R_eq R_1 R_2 V i i_1 i_2 : ℝ), assumptions R_eq R_1 R_2 V i i_1 i_2 := by
  exact ⟨1 / 2, 1, 1, 1, 2, 1, 1, by norm_num [assumptions, Phybook.ohms_law.formula,
    Phybook.kirchhoff_current_law.formula, Fin.sum_univ_succ]⟩

end Phybook.parallel_resistors
