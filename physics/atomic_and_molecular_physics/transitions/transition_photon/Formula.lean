module

public import Mathlib

@[expose] public section

namespace Phybook.transition_photon

/-- Photon from an atomic energy change: `E_p = E_u - E_d`. `E_p`: photon energy (J); `E_u`: higher
energy level (J); `E_d`: lower energy level (J). -/
def formula (E_p E_u E_d : ℝ) : Prop :=
  E_p = E_u - E_d

end Phybook.transition_photon
