module

public import Mathlib

@[expose] public section

namespace Phybook.rotational_second_law

/-- Newton's second law for rotation: `tau_net = I * alpha`. `tau_net`: net outside torque about the
axis (N*m); `I`: moment of inertia about the same axis (kg*m^2); `alpha`: angular acceleration
(rad/s^2). -/
def formula (τ_net I α : ℝ) : Prop :=
  τ_net = I * α

end Phybook.rotational_second_law
