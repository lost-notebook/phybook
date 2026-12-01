module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.heat_engines.engine_efficiency.Formula
public import physics.thermodynamics_and_heat_transfer.heat_engines.heat_engine_balance.Formula
public import physics.thermodynamics_and_heat_transfer.entropy.entropy_change.Formula
public import physics.thermodynamics_and_heat_transfer.laws_of_thermodynamics.second_law_thermodynamics.Formula

@[expose] public section

namespace Phybook.carnot_limit

/-- Carnot limit on efficiency: `e <= 1 - T_c / T_h`. `e`: engine efficiency, where 1 is 100%;
`T_c`: absolute temperature of the cold side (K); `T_h`: absolute temperature of the hot source
(K). -/
def formula (e T_c T_h : ℝ) : Prop :=
  e ≤ 1 - T_c / T_h

/-- Everything the result needs. -/
def assumptions (e T_c T_h W Q_h Q_c ΔS_h ΔS_c : ℝ) : Prop :=
  0 < T_c ∧ T_c < T_h ∧ 0 < Q_h ∧ 0 ≤ Q_c ∧ Phybook.engine_efficiency.formula e W Q_h ∧
    Phybook.heat_engine_balance.formula W Q_h Q_c ∧
    Phybook.entropy_change.formula ΔS_h (-Q_h) T_h ∧
    Phybook.entropy_change.formula ΔS_c Q_c T_c ∧
    Phybook.second_law_thermodynamics.formula (ΔS_h + ΔS_c)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (e T_c T_h W Q_h Q_c ΔS_h ΔS_c : ℝ),
    assumptions e T_c T_h W Q_h Q_c ΔS_h ΔS_c → formula e T_c T_h

end Phybook.carnot_limit
