module

public import Mathlib

@[expose] public section

namespace Phybook.air_fuel_ratio

/-- Air–fuel ratio: `AF = m_a / m_f`. `AF`: air–fuel ratio by mass; `m_a`: mass of air (kg); `m_f`:
mass of fuel (kg). -/
def formula (AF m_a m_f : ℝ) : Prop :=
  AF = m_a / m_f

end Phybook.air_fuel_ratio
