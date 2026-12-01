module

public import Mathlib

@[expose] public section

namespace Phybook.rotational_power

/-- Rotational power: `P = tau * omega`. `P`: power supplied by the torque (W); `tau`: torque about
the axis (N*m); `omega`: angular velocity (rad/s). -/
def formula (P τ ω : ℝ) : Prop :=
  P = τ * ω

end Phybook.rotational_power
