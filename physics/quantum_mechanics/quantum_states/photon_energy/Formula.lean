module

public import Mathlib

@[expose] public section

namespace Phybook.photon_energy

/-- Photon energy: `E = h * f`. `E`: energy of one photon (J); `h`: Planck constant (J*s); `f`:
frequency (Hz). -/
def formula (E h f : ℝ) : Prop :=
  E = h * f

end Phybook.photon_energy
