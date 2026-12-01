module

public import Mathlib

@[expose] public section

namespace Phybook.stefan_boltzmann_law

/-- Stefan–Boltzmann law: `P = e * sigma * A * T**4`. `P`: heat radiated by the surface (W); `e`:
emissivity of the surface, from 0 to 1; `sigma`: Stefan–Boltzmann constant (W/(m^2*K^4)); `A`:
surface area (m^2); `T`: absolute surface temperature (K). -/
def formula (P e σ A T : ℝ) : Prop :=
  P = e * σ * A * T ^ 4

end Phybook.stefan_boltzmann_law
