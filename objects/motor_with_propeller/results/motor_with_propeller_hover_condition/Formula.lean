module

public import Mathlib
public import physics.classical_mechanics.dynamics.newton_second_law.Formula

@[expose] public section

namespace Phybook.motor_with_propeller_hover_condition

/-- Motor with propeller: hover condition: `T = W`. `T`: thrust (N); `W`: weight of everything being
lifted (N). -/
def formula (T W : ℝ) : Prop :=
  T = W

/-- Everything the result needs. -/
def assumptions (T W m a : ℝ) : Prop :=
  0 < m ∧ a = 0 ∧ Phybook.newton_second_law.formula (T - W) m a

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (T W m a : ℝ),
    assumptions T W m a → formula T W

end Phybook.motor_with_propeller_hover_condition
