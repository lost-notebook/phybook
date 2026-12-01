module

public import Mathlib

@[expose] public section

namespace Phybook.kinetic_friction

/-- Kinetic friction: `f_k = mu_k * N`. `f_k`: size of the friction while sliding (N); `mu_k`:
measured coefficient of kinetic friction; `N`: normal force (N). -/
def formula (f_k μ_k N : ℝ) : Prop :=
  f_k = μ_k * N

end Phybook.kinetic_friction
