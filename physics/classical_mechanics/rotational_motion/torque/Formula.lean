module

public import Mathlib

@[expose] public section

namespace Phybook.torque

/-- Torque: `tau = r * F * sin(theta)`. `tau`: size of the torque about the axis (N*m); `r`:
distance from the axis to where the force acts (m); `F`: size of the force (N); `theta`: angle
between the force and the line from the axis (rad). -/
def formula (τ r F θ : ℝ) : Prop :=
  τ = r * F * Real.sin θ

end Phybook.torque
