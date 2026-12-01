module

public import Mathlib

@[expose] public section

namespace Phybook.rayleigh_criterion

/-- Rayleigh's resolution limit: `theta = 1.22 * lam / D`. `theta`: smallest angle between two
points that can just be told apart (rad); `lam`: wavelength (m); `D`: diameter of the opening
(m). -/
def formula (θ lam D : ℝ) : Prop :=
  θ = 1.22 * lam / D

end Phybook.rayleigh_criterion
