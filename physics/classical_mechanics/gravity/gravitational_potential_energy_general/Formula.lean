module

public import Mathlib

@[expose] public section

namespace Phybook.gravitational_potential_energy_general

/-- Gravitational energy of two objects: `U = -G * M * m / r`. `U`: gravitational potential energy
(J); `G`: gravitational constant (N*m^2/kg^2); `M`: larger mass (kg); `m`: smaller mass (kg);
`r`: distance between their centres (m). -/
def formula (U G M m r : ℝ) : Prop :=
  U = -(G * M * m / r)

end Phybook.gravitational_potential_energy_general
