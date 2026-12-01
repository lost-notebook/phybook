module

public import physics.statistical_mechanics.partition_functions.two_level_energy.Formula

public section

namespace Phybook.two_level_energy

/-- The probabilities add up to one and have the Boltzmann ratio. -/
theorem proof : statement := by
  rintro U ε k_B T P_0 P_1 ⟨_, _, hp, hs, hU, h⟩
  simp only [Phybook.boltzmann_ratio.formula] at *
  rw [sub_zero, div_eq_iff hp.ne', neg_div, Real.exp_neg] at h
  have he := Real.exp_pos (ε / (k_B * T))
  have h1 : P_1 * (Real.exp (ε / (k_B * T)) + 1) = 1 := by
    have h2 : P_1 * Real.exp (ε / (k_B * T)) = P_0 := by
      rw [h]
      field_simp
    linarith
  unfold formula
  rw [eq_div_iff (by positivity), hU]
  linear_combination ε * h1

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (U ε k_B T P_0 P_1 : ℝ), assumptions U ε k_B T P_0 P_1 := by
  exact ⟨0, 0, 1, 1, 1 / 2, 1 / 2, by norm_num [assumptions,
    Phybook.boltzmann_ratio.formula]⟩

end Phybook.two_level_energy
