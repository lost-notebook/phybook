module

public import physics.electromagnetism.induction.motional_emf.Formula

public section

namespace Phybook.motional_emf

/-- The loop's area grows by `l * v` each second, so the flux changes at `B * l * v`. -/
theorem proof : statement := by
  rintro emf B l v emf_s dΦ ⟨hB, hl, hv, h1, h2, h3⟩
  unfold Phybook.faraday_coil.formula at h1
  unfold formula
  rw [h3, h1, h2, show -(1 : ℝ) * (B * l * v) = -(B * l * v) by ring, abs_neg,
    abs_of_nonneg (mul_nonneg (mul_nonneg hB hl) hv)]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (emf B l v emf_s dΦ : ℝ), assumptions emf B l v emf_s dΦ := by
  exact ⟨0, 0, 0, 0, 0, 0, by norm_num [assumptions, Phybook.faraday_coil.formula]⟩

end Phybook.motional_emf
