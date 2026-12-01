module

public import physics.relativity.time_dilation_and_length_contraction.length_contraction.Formula

public section

namespace Phybook.length_contraction

/-- Compare the distance travelled using each time. -/
theorem proof : statement := by
  rintro L L_0 γ v Δt Δτ ⟨hg, _, h1, h2, h3⟩
  simp only [Phybook.time_dilation.formula] at *
  unfold formula
  rw [h3, h2, h1]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (L L_0 γ v Δt Δτ : ℝ), assumptions L L_0 γ v Δt Δτ := by
  exact ⟨1, 1, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.time_dilation.formula]⟩

end Phybook.length_contraction
