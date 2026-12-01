module

public import Mathlib

@[expose] public section

namespace Phybook.thrust_specific_fuel

/-- Thrust-specific fuel consumption: `TSFC = m_f / F`. `TSFC`: fuel used for each newton of thrust,
every second (kg/(N*s)); `m_f`: mass flow rate of fuel (kg/s); `F`: thrust (N). -/
def formula (TSFC m_f F : ℝ) : Prop :=
  TSFC = m_f / F

end Phybook.thrust_specific_fuel
