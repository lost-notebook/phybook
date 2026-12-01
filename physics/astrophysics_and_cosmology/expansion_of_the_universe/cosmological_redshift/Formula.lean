module

public import Mathlib

@[expose] public section

namespace Phybook.cosmological_redshift

/-- Cosmological redshift: `z = (lam_o - lam_e) / lam_e`. `z`: redshift; `lam_o`: observed
wavelength (m); `lam_e`: wavelength when sent out (m). -/
def formula (z lam_o lam_e : ℝ) : Prop :=
  z = (lam_o - lam_e) / lam_e

end Phybook.cosmological_redshift
