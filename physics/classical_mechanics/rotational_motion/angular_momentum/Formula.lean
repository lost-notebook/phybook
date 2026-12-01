module

public import Mathlib

@[expose] public section

namespace Phybook.angular_momentum

/-- Angular momentum: `L = I * omega`. `L`: angular momentum about the axis (kg*m^2/s); `I`: moment
of inertia about the same axis (kg*m^2); `omega`: angular velocity (rad/s). -/
def formula (L I ω : ℝ) : Prop :=
  L = I * ω

end Phybook.angular_momentum
