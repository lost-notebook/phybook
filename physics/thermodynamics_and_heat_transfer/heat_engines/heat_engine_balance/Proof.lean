module

public import physics.thermodynamics_and_heat_transfer.heat_engines.heat_engine_balance.Formula

public section

namespace Phybook.heat_engine_balance

/-- Over a full cycle, internal energy doesn't change. -/
theorem proof : statement := by
  rintro W Q_h Q_c ΔU Q ⟨_, _, hU, hQ, h1⟩
  unfold Phybook.first_law_thermodynamics.formula at h1
  unfold formula
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (W Q_h Q_c ΔU Q : ℝ), assumptions W Q_h Q_c ΔU Q := by
  exact ⟨1, 2, 1, 0, 1, by norm_num [assumptions, Phybook.first_law_thermodynamics.formula]⟩

end Phybook.heat_engine_balance
