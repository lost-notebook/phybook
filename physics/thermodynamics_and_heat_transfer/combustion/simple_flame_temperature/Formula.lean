module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.combustion.air_fuel_ratio.Formula
public import physics.thermodynamics_and_heat_transfer.combustion.combustion_heat.Formula
public import physics.thermodynamics_and_heat_transfer.temperature.specific_heat.Formula

@[expose] public section

namespace Phybook.simple_flame_temperature

/-- Simple ideal flame temperature: `T_ad = T_0 + q_f / ((1 + AF) * c_p)`. `T_ad`: ideal flame
temperature (K); `T_0`: starting temperature (K); `q_f`: lower heating value of the fuel (J/kg);
`AF`: air–fuel ratio by mass; `c_p`: average specific heat of the products (J/(kg*K)). -/
def formula (T_ad T_0 q_f AF c_p : ℝ) : Prop :=
  T_ad = T_0 + q_f / ((1 + AF) * c_p)

/-- Everything the result needs. -/
def assumptions (T_ad T_0 q_f AF c_p Q m_a m_f : ℝ) : Prop :=
  0 < m_f ∧ 0 < m_a ∧ 0 < c_p ∧ Phybook.air_fuel_ratio.formula AF m_a m_f ∧
    Phybook.combustion_heat.formula Q m_f q_f ∧
    Phybook.specific_heat.formula Q (m_f + m_a) c_p (T_ad - T_0)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (T_ad T_0 q_f AF c_p Q m_a m_f : ℝ),
    assumptions T_ad T_0 q_f AF c_p Q m_a m_f → formula T_ad T_0 q_f AF c_p

end Phybook.simple_flame_temperature
