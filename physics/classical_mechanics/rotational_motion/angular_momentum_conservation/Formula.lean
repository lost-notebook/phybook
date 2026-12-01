module

public import Mathlib

@[expose] public section

namespace Phybook.angular_momentum_conservation

/-- Conservation of angular momentum: `L_i = L_f`. `L_i`: starting angular momentum about the axis
(kg*m^2/s); `L_f`: final angular momentum about the same axis (kg*m^2/s). -/
def formula (L_i L_f : ℝ) : Prop :=
  L_i = L_f

end Phybook.angular_momentum_conservation
