module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.laws_of_thermodynamics.first_law_thermodynamics.Formula

@[expose] public section

namespace Phybook.heat_engine_balance

/-- Heat engine energy balance: `W = Q_h - Q_c`. `W`: work done by the engine in one cycle (J);
`Q_h`: heat taken from the hot source in one cycle (J); `Q_c`: heat given to the cold side in
one cycle (J). -/
def formula (W Q_h Q_c : ℝ) : Prop :=
  W = Q_h - Q_c

/-- Everything the result needs. -/
def assumptions (W Q_h Q_c ΔU Q : ℝ) : Prop :=
  0 ≤ Q_h ∧ 0 ≤ Q_c ∧ ΔU = 0 ∧ Q = Q_h - Q_c ∧
    Phybook.first_law_thermodynamics.formula ΔU Q W

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (W Q_h Q_c ΔU Q : ℝ),
    assumptions W Q_h Q_c ΔU Q → formula W Q_h Q_c

end Phybook.heat_engine_balance
