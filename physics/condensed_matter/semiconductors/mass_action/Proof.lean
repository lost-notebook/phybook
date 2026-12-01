module

public import physics.condensed_matter.semiconductors.mass_action.Formula

public section

namespace Phybook.mass_action

/-- Multiply the concentrations, and the Fermi level cancels. -/
theorem proof : statement := by
  rintro n p N_c N_v E_g k_B T E_c E_v E_F ⟨_, _, hg, hn, hp⟩
  have h : Real.exp (-(E_c - E_F) / (k_B * T)) * Real.exp (-(E_F - E_v) / (k_B * T)) =
      Real.exp (-E_g / (k_B * T)) := by
    rw [← Real.exp_add, hg]
    congr 1
    ring
  unfold formula
  rw [hn, hp, ← h]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (n p N_c N_v E_g k_B T E_c E_v E_F : ℝ), assumptions n p N_c N_v E_g k_B T E_c E_v E_F := by
  exact ⟨1, 1, 1, 1, 0, 1, 1, 0, 0, 0, by norm_num [assumptions]⟩

end Phybook.mass_action
