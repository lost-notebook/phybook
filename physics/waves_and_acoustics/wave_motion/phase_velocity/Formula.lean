module

public import Mathlib

@[expose] public section

namespace Phybook.phase_velocity

/-- Phase velocity: `v_p = omega / k`. `v_p`: phase velocity (m/s); `omega`: angular frequency
(rad/s); `k`: wave number, 2π divided by the wavelength (rad/m). -/
def formula (v_p ω k : ℝ) : Prop :=
  v_p = ω / k

end Phybook.phase_velocity
