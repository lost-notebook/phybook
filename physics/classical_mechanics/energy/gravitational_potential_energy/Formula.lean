module

public import Mathlib

@[expose] public section

namespace Phybook.gravitational_potential_energy

/-- Gravitational energy near the Earth's surface: `U = m * g * h`. `U`: gravitational potential
energy (J); `m`: mass (kg); `g`: strength of gravity (m/s^2); `h`: height above a chosen zero
level (m). -/
def formula (U m g h : ℝ) : Prop :=
  U = m * g * h

end Phybook.gravitational_potential_energy
