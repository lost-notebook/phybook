module

public import Mathlib

@[expose] public section

namespace Phybook.universal_gravitation

/-- Newton's law of gravitation: `F = G * m_1 * m_2 / r**2`. `F`: size of the pull between the
objects (N); `G`: gravitational constant (N*m^2/kg^2); `m_1`: mass of the first object (kg);
`m_2`: mass of the second object (kg); `r`: distance between their centres (m). -/
def formula (F G m_1 m_2 r : ℝ) : Prop :=
  F = G * m_1 * m_2 / r ^ 2

end Phybook.universal_gravitation
