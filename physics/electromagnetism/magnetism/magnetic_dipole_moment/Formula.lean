module

public import Mathlib

@[expose] public section

namespace Phybook.magnetic_dipole_moment

/-- Magnetic dipole moment of a coil: `m_d = N * I * A`. `m_d`: size of the magnetic dipole moment
(A*m^2); `N`: number of turns; `I`: current in the wire (A); `A`: area of one turn (m^2). -/
def formula (m_d N I A : ℝ) : Prop :=
  m_d = N * I * A

end Phybook.magnetic_dipole_moment
