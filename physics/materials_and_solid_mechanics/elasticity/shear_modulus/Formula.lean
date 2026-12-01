module

public import Mathlib

@[expose] public section

namespace Phybook.shear_modulus

/-- Hooke's law for shear: `tau = G * gam`. `tau`: shear stress (Pa); `G`: measured shear modulus
(Pa); `gam`: shear strain, as an angle (rad). -/
def formula (τ G γ : ℝ) : Prop :=
  τ = G * γ

end Phybook.shear_modulus
