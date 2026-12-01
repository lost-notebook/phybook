module

public import physics.nuclear_physics.radiation_and_matter.compton_shift.Formula

public section

namespace Phybook.compton_shift

/-- Remove the electron's momentum from the two conservation equations. -/
theorem proof : statement := by
  rintro lam_2 lam_1 h θ m_e c_0 p₁ p₂ p_e ⟨h1, h2, hh, hm, hc, e1, e2, e3, e4⟩
  have key : m_e * c_0 * (p₁ - p₂) = p₁ * p₂ * (1 - Real.cos θ) := by
    have hc2 : (2 : ℝ) * c_0 ^ 2 ≠ 0 := by positivity
    apply mul_left_cancel₀ hc2
    linear_combination e4 + c_0 ^ 2 * e3
  rw [e1, e2] at key
  unfold formula
  rw [eq_div_iff (by positivity)]
  field_simp at key
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (lam_2 lam_1 h θ m_e c_0 p₁ p₂ p_e : ℝ), assumptions lam_2 lam_1 h θ m_e c_0 p₁ p₂ p_e := by
  exact ⟨1, 1, 1, 0, 1, 1, 1, 1, 0, by norm_num [assumptions]⟩

end Phybook.compton_shift
