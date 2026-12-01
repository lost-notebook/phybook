module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.laws_of_thermodynamics.first_law_thermodynamics.Formula

@[expose] public section

namespace Phybook.refrigerator_balance

/-- Refrigerator energy balance: `Q_h = Q_c + W`. `Q_h`: heat given to the warm side in one cycle
(J); `Q_c`: heat taken from the cold space in one cycle (J); `W`: work put into the refrigerator
in one cycle (J). -/
def formula (Q_h Q_c W : ℝ) : Prop :=
  Q_h = Q_c + W

/-- Everything the result needs. -/
def assumptions (Q_h Q_c W ΔU Q W_by : ℝ) : Prop :=
  0 ≤ Q_c ∧ 0 ≤ W ∧ ΔU = 0 ∧ Q = Q_c - Q_h ∧ W_by = -W ∧
    Phybook.first_law_thermodynamics.formula ΔU Q W_by

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (Q_h Q_c W ΔU Q W_by : ℝ),
    assumptions Q_h Q_c W ΔU Q W_by → formula Q_h Q_c W

end Phybook.refrigerator_balance
