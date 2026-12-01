module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.heat_engines.refrigerator_performance.Formula
public import physics.thermodynamics_and_heat_transfer.heat_engines.refrigerator_balance.Formula
public import physics.thermodynamics_and_heat_transfer.entropy.entropy_change.Formula
public import physics.thermodynamics_and_heat_transfer.laws_of_thermodynamics.second_law_thermodynamics.Formula

@[expose] public section

namespace Phybook.refrigerator_limit

/-- Carnot limit for a refrigerator: `COP <= T_c / (T_h - T_c)`. `COP`: coefficient of performance
for cooling; `T_c`: absolute temperature of the cold space (K); `T_h`: absolute temperature of
the warm side (K). -/
def formula (COP T_c T_h : ℝ) : Prop :=
  COP ≤ T_c / (T_h - T_c)

/-- Everything the result needs. -/
def assumptions (COP T_c T_h Q_h Q_c W ΔS_h ΔS_c : ℝ) : Prop :=
  0 < T_c ∧ T_c < T_h ∧ 0 < W ∧ 0 ≤ Q_c ∧ Phybook.refrigerator_performance.formula COP Q_c W ∧
    Phybook.refrigerator_balance.formula Q_h Q_c W ∧
    Phybook.entropy_change.formula ΔS_h Q_h T_h ∧
    Phybook.entropy_change.formula ΔS_c (-Q_c) T_c ∧
    Phybook.second_law_thermodynamics.formula (ΔS_h + ΔS_c)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (COP T_c T_h Q_h Q_c W ΔS_h ΔS_c : ℝ),
    assumptions COP T_c T_h Q_h Q_c W ΔS_h ΔS_c → formula COP T_c T_h

end Phybook.refrigerator_limit
