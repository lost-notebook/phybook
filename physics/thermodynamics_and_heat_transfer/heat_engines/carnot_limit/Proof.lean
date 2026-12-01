module

public import physics.thermodynamics_and_heat_transfer.heat_engines.carnot_limit.Formula

public section

namespace Phybook.carnot_limit

/-- The total entropy can't fall, so the engine must release a minimum amount of heat. -/
theorem proof : statement := by
  rintro e T_c T_h W Q_h Q_c ΔS_h ΔS_c ⟨hc, hlt, hQ, _, h1, h2, h3, h4, h5⟩
  unfold Phybook.engine_efficiency.formula at h1
  unfold Phybook.heat_engine_balance.formula at h2
  unfold Phybook.entropy_change.formula at h3 h4
  unfold Phybook.second_law_thermodynamics.formula at h5
  have hh : 0 < T_h := hc.trans hlt
  have h6 : Q_h / T_h ≤ Q_c / T_c := by
    rw [h3, h4, neg_div] at h5
    linarith
  rw [div_le_div_iff₀ hh hc] at h6
  have h7 : T_c / T_h ≤ Q_c / Q_h := by
    rw [div_le_div_iff₀ hh hQ]
    linarith
  have h8 : (Q_h - Q_c) / Q_h = 1 - Q_c / Q_h := by field_simp
  unfold formula
  rw [h1, h2, h8]
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (e T_c T_h W Q_h Q_c ΔS_h ΔS_c : ℝ), assumptions e T_c T_h W Q_h Q_c ΔS_h ΔS_c := by
  exact ⟨1 / 2, 1, 2, 1, 2, 1, -1, 1, by norm_num [assumptions,
    Phybook.engine_efficiency.formula, Phybook.heat_engine_balance.formula,
    Phybook.entropy_change.formula, Phybook.second_law_thermodynamics.formula]⟩

end Phybook.carnot_limit
