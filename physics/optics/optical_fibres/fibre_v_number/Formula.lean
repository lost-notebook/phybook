module

public import Mathlib

@[expose] public section

namespace Phybook.fibre_v_number

/-- Fibre V number: `V_f = 2 * pi * a * NA / lam`. `V_f`: V number; `a`: radius of the fibre's core
(m); `NA`: numerical aperture; `lam`: wavelength in empty space (m). -/
def formula (V_f a NA lam : ℝ) : Prop :=
  V_f = 2 * Real.pi * a * NA / lam

end Phybook.fibre_v_number
