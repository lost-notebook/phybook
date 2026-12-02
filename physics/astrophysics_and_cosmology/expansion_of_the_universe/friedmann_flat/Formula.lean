module

public import Mathlib

@[expose] public section

namespace Phybook.friedmann_flat

/-- Expansion rate of a flat universe (Friedmann equation): `H**2 = 8 * pi * G * rho / 3`. `H`:
Hubble parameter, the expansion rate (1/s); `G`: gravitational constant (m^3/(kg*s^2)); `rho`:
total mass density, including the mass equivalent of radiation and dark energy (kg/m^3). -/
def formula (H G ρ : ℝ) : Prop :=
  H ^ 2 = 8 * Real.pi * G * ρ / 3

end Phybook.friedmann_flat
