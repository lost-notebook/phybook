module

public import physics.thermodynamics_and_heat_transfer.heat_engines.refrigerator_limit.Formula

public section

namespace Phybook.refrigerator_limit

/-- The total entropy can't fall, so moving heat from cold to warm needs a minimum amount of work. -/
theorem proof : statement := by
  rintro COP T_c T_h Q_h Q_c W ΔS_h ΔS_c ⟨hc, hlt, hW, _, h1, h2, h3, h4, h5⟩
  unfold Phybook.refrigerator_performance.formula at h1
  unfold Phybook.refrigerator_balance.formula at h2
  unfold Phybook.entropy_change.formula at h3 h4
  unfold Phybook.second_law_thermodynamics.formula at h5
  have hh : 0 < T_h := hc.trans hlt
  have hd : 0 < T_h - T_c := sub_pos.mpr hlt
  have h6 : Q_c / T_c ≤ Q_h / T_h := by
    rw [h3, h4, neg_div] at h5
    linarith
  rw [div_le_div_iff₀ hc hh, h2] at h6
  unfold formula
  rw [h1, div_le_div_iff₀ hW hd]
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (COP T_c T_h Q_h Q_c W ΔS_h ΔS_c : ℝ), assumptions COP T_c T_h Q_h Q_c W ΔS_h ΔS_c := by
  exact ⟨1, 1, 2, 2, 1, 1, 1, -1, by norm_num [assumptions,
    Phybook.refrigerator_performance.formula, Phybook.refrigerator_balance.formula,
    Phybook.entropy_change.formula, Phybook.second_law_thermodynamics.formula]⟩

end Phybook.refrigerator_limit
