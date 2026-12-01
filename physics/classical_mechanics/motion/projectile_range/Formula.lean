module

public import Mathlib
public import physics.classical_mechanics.motion.projectile_motion.Formula

@[expose] public section

namespace Phybook.projectile_range

/-- Projectile range on level ground: `R = v_0**2 * sin(2 * theta) / g`. `R`: horizontal distance
(m); `v_0`: launch speed (m/s); `theta`: launch angle above horizontal (rad); `g`: strength of
gravity (m/s^2). -/
def formula (R v_0 θ g : ℝ) : Prop :=
  R = v_0 ^ 2 * Real.sin (2 * θ) / g

/-- Everything the result needs. -/
def assumptions (R v_0 θ g t : ℝ) : Prop :=
  0 < g ∧ 0 < t ∧ Phybook.projectile_motion.formula R 0 (v_0 * Real.cos θ) 0 0 (v_0 * Real.sin θ) g t

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (R v_0 θ g t : ℝ),
    assumptions R v_0 θ g t → formula R v_0 θ g

end Phybook.projectile_range
