module

public import physics.thermodynamics_and_heat_transfer.heat_engines.refrigerator_balance.Formula

public section

namespace Phybook.refrigerator_balance

/-- Over a full cycle, internal energy doesn't change. -/
theorem proof : statement := by
  rintro Q_h Q_c W ΔU Q W_by ⟨_, _, hU, hQ, hW, h1⟩
  unfold Phybook.first_law_thermodynamics.formula at h1
  unfold formula
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (Q_h Q_c W ΔU Q W_by : ℝ), assumptions Q_h Q_c W ΔU Q W_by := by
  exact ⟨2, 1, 1, 0, -1, -1, by norm_num [assumptions,
    Phybook.first_law_thermodynamics.formula]⟩

end Phybook.refrigerator_balance
