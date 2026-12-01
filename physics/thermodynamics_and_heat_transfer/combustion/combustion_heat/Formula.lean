module

public import Mathlib

@[expose] public section

namespace Phybook.combustion_heat

/-- Heat from burning fuel: `Q = m_f * q_f`. `Q`: heat released by complete burning (J); `m_f`: mass
of fuel (kg); `q_f`: measured heating value (J/kg). -/
def formula (Q m_f q_f : ℝ) : Prop :=
  Q = m_f * q_f

end Phybook.combustion_heat
