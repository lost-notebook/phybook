module

public import Mathlib

@[expose] public section

namespace Phybook.von_mises_stress

/-- Von Mises stress: `sigma_v = sqrt(sigma**2 + 3 * tau**2)`. `sigma_v`: von Mises stress (Pa);
`sigma`: normal stress (Pa); `tau`: shear stress (Pa). -/
def formula (σ_v σ τ : ℝ) : Prop :=
  σ_v = Real.sqrt (σ ^ 2 + 3 * τ ^ 2)

end Phybook.von_mises_stress
