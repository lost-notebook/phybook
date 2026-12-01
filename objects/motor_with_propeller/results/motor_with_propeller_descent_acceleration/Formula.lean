module

public import Mathlib
public import physics.classical_mechanics.dynamics.newton_second_law.Formula

@[expose] public section

namespace Phybook.motor_with_propeller_descent_acceleration

/-- Motor with propeller: descent acceleration: `a = (T - W + F_d) / m`. `a`: acceleration, with up
as positive (m/s^2); `T`: thrust (N); `W`: weight of everything being lifted (N); `F_d`: size of
the air drag (N); `m`: mass of everything being lifted (kg). -/
def formula (a T W F_d m : ℝ) : Prop :=
  a = (T - W + F_d) / m

/-- Everything the result needs. -/
def assumptions (a T W F_d m : ℝ) : Prop :=
  0 < m ∧ 0 ≤ F_d ∧ Phybook.newton_second_law.formula (T - W + F_d) m a

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (a T W F_d m : ℝ),
    assumptions a T W F_d m → formula a T W F_d m

end Phybook.motor_with_propeller_descent_acceleration
