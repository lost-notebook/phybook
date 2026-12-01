module

public import Mathlib
public import physics.classical_mechanics.forces.weight.Formula
public import objects.motor_with_propeller.results.motor_with_propeller_hover_condition.Formula

@[expose] public section

namespace Phybook.motor_with_propeller_maximum_extra_mass

/-- At its hover limit, the unit can carry extra mass `x_max` (kg). `T_max` is its maximum thrust
(N), `g` the strength of gravity (m/s²) and `m_unit` its mass without extra load (kg). For any
extra mass `x ≥ 0`, its thrust is enough to hover exactly when `x ≤ x_max`. -/
def formula (x_max T_max g m_unit : ℝ) : Prop :=
  x_max = T_max / g - m_unit ∧
    ∀ x : ℝ, 0 ≤ x → ((m_unit + x) * g ≤ T_max ↔ x ≤ x_max)

/-- Everything the result needs. -/
def assumptions (x_max T_max g m_unit W : ℝ) : Prop :=
  0 < g ∧ 0 < m_unit ∧ 0 < T_max ∧ Phybook.motor_with_propeller_hover_condition.formula T_max W ∧
    Phybook.weight.formula W (m_unit + x_max) g

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (x_max T_max g m_unit W : ℝ),
    assumptions x_max T_max g m_unit W → formula x_max T_max g m_unit

end Phybook.motor_with_propeller_maximum_extra_mass
