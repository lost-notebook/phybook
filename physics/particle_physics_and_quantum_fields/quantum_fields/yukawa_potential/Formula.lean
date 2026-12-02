module

public import Mathlib

@[expose] public section

namespace Phybook.yukawa_potential

/-- Potential from a force carried by a massive particle: `phi = Q / (4 * pi * eps_0 * r) * exp(-m *
c_0 * r / hbar)`. `phi`: potential at distance r (V); `Q`: source charge (C); `eps_0`:
permittivity of empty space (F/m); `r`: distance from the source (m); `m`: mass of the particle
that carries the force (kg); `c_0`: speed of light in empty space (m/s); `hbar`: reduced Planck
constant (J*s). -/
def formula (φ Q ε_0 r m c_0 ħ : ℝ) : Prop :=
  φ = Q / (4 * Real.pi * ε_0 * r) * Real.exp (-m * c_0 * r / ħ)

end Phybook.yukawa_potential
