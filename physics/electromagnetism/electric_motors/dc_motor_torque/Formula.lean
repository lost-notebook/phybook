module

public import Mathlib

@[expose] public section

namespace Phybook.dc_motor_torque

/-- DC motor torque: `tau = K_t * i`. `tau`: torque produced inside the motor, before friction
(N*m); `K_t`: measured torque constant (N*m/A); `i`: current through the motor windings (A). -/
def formula (τ K_t i : ℝ) : Prop :=
  τ = K_t * i

end Phybook.dc_motor_torque
