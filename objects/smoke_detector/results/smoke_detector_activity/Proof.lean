module

public import objects.smoke_detector.results.smoke_detector_activity.Formula

public section

namespace Phybook.smoke_detector_activity

/-- Activity falls at the same rate as the number of nuclei. -/
theorem proof : statement := by
  rintro A_c A_0 lam t N N_0 ⟨_, h1, h2, h3⟩
  simp only [Phybook.radioactive_activity.formula, Phybook.radioactive_decay.formula] at *
  unfold formula
  rw [h2, h3, h1]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (A_c A_0 lam t N N_0 : ℝ), assumptions A_c A_0 lam t N N_0 := by
  exact ⟨0, 0, 1, 0, 0, 0, by norm_num [assumptions,
    Phybook.radioactive_activity.formula,
    Phybook.radioactive_decay.formula]⟩

end Phybook.smoke_detector_activity
