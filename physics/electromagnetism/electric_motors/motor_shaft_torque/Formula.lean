module

public import Mathlib

@[expose] public section

namespace Phybook.motor_shaft_torque

/-- Motor shaft torque: `tau_s = tau - tau_f`. `tau_s`: torque available at the shaft (N*m); `tau`:
torque made inside the motor (N*m); `tau_f`: measured friction torque (N*m). -/
def formula (τ_s τ τ_f : ℝ) : Prop :=
  τ_s = τ - τ_f

end Phybook.motor_shaft_torque
