module

public import Mathlib

@[expose] public section

namespace Phybook.wien_law

/-- Wien's displacement law: `lam_max = b_w / T`. `lam_max`: peak wavelength, when plotted by
wavelength (m); `b_w`: Wien's displacement constant, about 2.898 × 10⁻³ m·K (m*K); `T`: absolute
temperature (K). -/
def formula (lam_max b_w T : ℝ) : Prop :=
  lam_max = b_w / T

end Phybook.wien_law
