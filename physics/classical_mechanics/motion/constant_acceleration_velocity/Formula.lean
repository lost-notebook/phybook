module

public import Mathlib
public import physics.classical_mechanics.motion.instantaneous_acceleration.Formula

@[expose] public section

namespace Phybook.constant_acceleration_velocity

/-- Velocity with constant acceleration: `v = v_0 + a * t`. `v`: velocity at time t (m/s); `v_0`:
velocity at time zero (m/s); `a`: constant acceleration (m/s^2); `t`: time since the start (s). -/
def formula (v v_0 a t : ℝ) : Prop :=
  v = v_0 + a * t

/-- Everything the result needs. -/
def assumptions (v v_0 a t : ℝ) (vel : ℝ → ℝ) : Prop :=
  Phybook.instantaneous_acceleration.formula vel (fun _ => a) ∧ vel 0 = v_0 ∧ v = vel t

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (v v_0 a t : ℝ) (vel : ℝ → ℝ),
    assumptions v v_0 a t vel → formula v v_0 a t

end Phybook.constant_acceleration_velocity
