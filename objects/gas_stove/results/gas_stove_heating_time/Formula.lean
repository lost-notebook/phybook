module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.temperature.specific_heat.Formula

@[expose] public section

namespace Phybook.gas_stove_heating_time

/-- Gas stove: time to heat water: `t = m_w * c * dT / (eta_s * P_f)`. `t`: heating time (s); `m_w`:
mass of the water (kg); `c`: specific heat of the water (J/(kg*K)); `dT`: temperature rise (K);
`eta_s`: fraction of the fuel's heat that reaches the water; `P_f`: fuel's heating power, using
its heating value (W). -/
def formula (t m_w c ΔT η_s P_f : ℝ) : Prop :=
  t = m_w * c * ΔT / (η_s * P_f)

/-- Everything the result needs. -/
def assumptions (t m_w c ΔT η_s P_f Q : ℝ) : Prop :=
  0 < η_s ∧ 0 < P_f ∧ Phybook.specific_heat.formula Q m_w c ΔT ∧ Q = η_s * P_f * t

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (t m_w c ΔT η_s P_f Q : ℝ),
    assumptions t m_w c ΔT η_s P_f Q → formula t m_w c ΔT η_s P_f

end Phybook.gas_stove_heating_time
