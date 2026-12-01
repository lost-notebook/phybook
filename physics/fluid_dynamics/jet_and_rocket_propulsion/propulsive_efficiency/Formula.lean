module

public import Mathlib
public import physics.fluid_dynamics.jet_and_rocket_propulsion.general_thrust.Formula
public import physics.classical_mechanics.energy.mechanical_power.Formula

@[expose] public section

namespace Phybook.propulsive_efficiency

/-- Propulsive efficiency: `eta_p = 2 / (1 + v_e / v_0)`. `eta_p`: propulsive efficiency; `v_e`:
exhaust speed relative to the engine (m/s); `v_0`: flight speed relative to the air (m/s). -/
def formula (η_p v_e v_0 : ℝ) : Prop :=
  η_p = 2 / (1 + v_e / v_0)

/-- Everything the result needs. -/
def assumptions (η_p v_e v_0 F m p A P_u P_a : ℝ) : Prop :=
  0 < m ∧ 0 < v_0 ∧ v_0 < v_e ∧ Phybook.general_thrust.formula F m v_e m v_0 p p A ∧
    Phybook.mechanical_power.formula P_u F v_0 ∧ P_a = m * (v_e ^ 2 - v_0 ^ 2) / 2 ∧ η_p = P_u / P_a

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (η_p v_e v_0 F m p A P_u P_a : ℝ),
    assumptions η_p v_e v_0 F m p A P_u P_a → formula η_p v_e v_0

end Phybook.propulsive_efficiency
