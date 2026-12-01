module

public import physics.classical_mechanics.energy.mechanical_energy_conservation.Formula

public section

namespace Phybook.mechanical_energy_conservation

/-- The same work increases kinetic energy and reduces potential energy. -/
theorem proof : statement := by
  rintro K_i U_i K_f U_f W_net ⟨h1, h2⟩
  unfold Phybook.work_energy_theorem.formula at h1
  unfold Phybook.conservative_work.formula at h2
  unfold formula
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (K_i U_i K_f U_f W_net : ℝ), assumptions K_i U_i K_f U_f W_net := by
  exact ⟨0, 1, 1, 0, 1, by norm_num [assumptions, Phybook.work_energy_theorem.formula,
    Phybook.conservative_work.formula]⟩

end Phybook.mechanical_energy_conservation
