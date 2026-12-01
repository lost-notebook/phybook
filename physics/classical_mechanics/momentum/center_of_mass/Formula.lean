module

public import Mathlib

@[expose] public section

namespace Phybook.center_of_mass

/-- Centre of mass of two objects: `x_cm = (m_1 * x_1 + m_2 * x_2) / (m_1 + m_2)`. `x_cm`: position
of the centre of mass (m); `m_1`: mass of object 1 (kg); `x_1`: position of object 1 (m); `m_2`:
mass of object 2 (kg); `x_2`: position of object 2 (m). -/
def formula (x_cm m_1 x_1 m_2 x_2 : ℝ) : Prop :=
  x_cm = (m_1 * x_1 + m_2 * x_2) / (m_1 + m_2)

end Phybook.center_of_mass
