module

public import Mathlib
public import physics.classical_mechanics.motion.instantaneous_velocity.Formula
public import physics.classical_mechanics.motion.instantaneous_acceleration.Formula

@[expose] public section

namespace Phybook.centripetal_acceleration

/-- Centripetal acceleration: `a_c = v**2 / r`. `a_c`: size of the acceleration toward the centre
(m/s^2); `v`: constant speed (m/s); `r`: radius of the circle (m). -/
def formula (a_c v r : ℝ) : Prop :=
  a_c = v ^ 2 / r

/-- Everything the result needs. -/
def assumptions (a_c v r ω : ℝ) (x y v_x v_y a_x a_y : ℝ → ℝ) : Prop :=
  0 < r ∧ 0 ≤ a_c ∧
    x = (fun t => r * Real.cos (ω * t)) ∧ y = (fun t => r * Real.sin (ω * t)) ∧
    Phybook.instantaneous_velocity.formula x v_x ∧ Phybook.instantaneous_velocity.formula y v_y ∧
    Phybook.instantaneous_acceleration.formula v_x a_x ∧
    Phybook.instantaneous_acceleration.formula v_y a_y ∧
    (∀ t, v ^ 2 = v_x t ^ 2 + v_y t ^ 2) ∧ (∀ t, a_c ^ 2 = a_x t ^ 2 + a_y t ^ 2)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (a_c v r ω : ℝ) (x y v_x v_y a_x a_y : ℝ → ℝ),
    assumptions a_c v r ω x y v_x v_y a_x a_y → formula a_c v r

end Phybook.centripetal_acceleration
