module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.heat_engines.refrigerator_balance.Formula
public import physics.thermodynamics_and_heat_transfer.heat_engines.refrigerator_performance.Formula

@[expose] public section

namespace Phybook.refrigerator_heat_to_room

/-- Refrigerator: heat released to the room: `Q_h = Q_c * (1 + 1 / COP)`. `Q_h`: heat released to
the room in one cycle (J); `Q_c`: heat taken from the cold space in one cycle (J); `COP`:
coefficient of performance for cooling. -/
def formula (Q_h Q_c COP : ℝ) : Prop :=
  Q_h = Q_c * (1 + 1 / COP)

/-- Everything the result needs. -/
def assumptions (Q_h Q_c COP W : ℝ) : Prop :=
  0 < Q_c ∧ 0 < W ∧ Phybook.refrigerator_balance.formula Q_h Q_c W ∧
    Phybook.refrigerator_performance.formula COP Q_c W

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (Q_h Q_c COP W : ℝ),
    assumptions Q_h Q_c COP W → formula Q_h Q_c COP

end Phybook.refrigerator_heat_to_room
