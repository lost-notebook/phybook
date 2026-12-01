module

public import physics.electromagnetism.induction.transformer.Formula

public section

namespace Phybook.transformer

/-- The same changing flux passes through every turn, so it cancels out. -/
theorem proof : statement := by
  rintro V_s V_p N_s N_p dΦ ⟨_, hp, hd, h1, h2⟩
  unfold Phybook.faraday_coil.formula at h1 h2
  have hp' := hp.ne'
  unfold formula
  rw [h1, h2]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (V_s V_p N_s N_p dΦ : ℝ), assumptions V_s V_p N_s N_p dΦ := by
  exact ⟨-2, -1, 2, 1, 1, by norm_num [assumptions, Phybook.faraday_coil.formula]⟩

end Phybook.transformer
