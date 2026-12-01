module

public import Mathlib
public import physics.classical_mechanics.motion.centripetal_acceleration.Formula
public import physics.classical_mechanics.dynamics.newton_second_law.Formula

@[expose] public section

namespace Phybook.centripetal_force

/-- Centripetal force: `F_c = m * v**2 / r`. `F_c`: net force needed toward the centre (N); `m`:
mass (kg); `v`: speed (m/s); `r`: radius of the circle (m). -/
def formula (F_c m v r : ℝ) : Prop :=
  F_c = m * v ^ 2 / r

/-- Everything the result needs. -/
def assumptions (F_c m v r a_c : ℝ) : Prop :=
  0 < m ∧ 0 < r ∧ Phybook.centripetal_acceleration.formula a_c v r ∧
    Phybook.newton_second_law.formula F_c m a_c

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (F_c m v r a_c : ℝ),
    assumptions F_c m v r a_c → formula F_c m v r

end Phybook.centripetal_force
