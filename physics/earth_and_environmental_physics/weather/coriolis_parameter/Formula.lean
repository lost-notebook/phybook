module

public import Mathlib

@[expose] public section

namespace Phybook.coriolis_parameter

/-- Coriolis acceleration: `f_c = 2 * Omega * sin(phi); a_c = f_c * v`. `f_c`: Coriolis parameter
(rad/s); `Omega`: Earth's spin rate, about 7.292 × 10⁻⁵ rad/s (rad/s); `phi`: latitude, positive
in the north (rad); `a_c`: sideways horizontal acceleration; its sign shows the side (m/s^2);
`v`: horizontal speed relative to the ground (m/s). -/
def formula (f_c Ω φ a_c v : ℝ) : Prop :=
  f_c = 2 * Ω * Real.sin φ ∧ a_c = f_c * v

end Phybook.coriolis_parameter
