module

public import physics.electromagnetism.induction.motional_emf.Formula

public section

namespace Phybook.motional_emf

/-- The rod's velocity is at right angles to the field, so each charge feels force `q * v * B`
along the rod. -/
theorem proof : statement := by
  rintro emf B l v q F ⟨hq, h1, h2⟩
  unfold Phybook.magnetic_force_on_charge.formula at h1
  unfold formula
  rw [h2, h1, Real.sin_pi_div_two]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (emf B l v q F : ℝ), assumptions emf B l v q F := by
  exact ⟨0, 0, 0, 0, 1, 0, by norm_num [assumptions, Phybook.magnetic_force_on_charge.formula]⟩

end Phybook.motional_emf
