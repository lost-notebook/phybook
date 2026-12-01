module

public import Mathlib

@[expose] public section

namespace Phybook.de_broglie_wavelength

/-- De Broglie wavelength: `lam = h / p`. `lam`: wavelength (m); `h`: Planck constant (J*s); `p`:
size of the momentum (kg*m/s). -/
def formula (lam h p : ℝ) : Prop :=
  lam = h / p

end Phybook.de_broglie_wavelength
