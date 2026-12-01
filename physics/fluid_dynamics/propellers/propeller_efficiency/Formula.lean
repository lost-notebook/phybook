module

public import Mathlib
public import physics.fluid_dynamics.propellers.advance_ratio.Formula
public import physics.fluid_dynamics.propellers.propeller_thrust.Formula
public import physics.fluid_dynamics.propellers.propeller_torque.Formula
public import physics.classical_mechanics.rotational_motion.spin_rate.Formula
public import physics.classical_mechanics.energy.mechanical_power.Formula
public import physics.classical_mechanics.rotational_motion.rotational_power.Formula

@[expose] public section

namespace Phybook.propeller_efficiency

/-- Propeller efficiency: `eta = J_p * C_T / (2 * pi * C_Q)`. `eta`: propeller efficiency; `J_p`:
advance ratio; `C_T`: thrust coefficient at this advance ratio; `C_Q`: torque coefficient at
this advance ratio. -/
def formula (η J_p C_T C_Q : ℝ) : Prop :=
  η = J_p * C_T / (2 * Real.pi * C_Q)

/-- Everything the result needs. -/
def assumptions (η J_p C_T C_Q ρ n D T Q v ω P_u P_s : ℝ) : Prop :=
  0 < C_Q ∧ 0 < ρ ∧ 0 < n ∧ 0 < D ∧ Phybook.advance_ratio.formula J_p v n D ∧
    Phybook.propeller_thrust.formula T C_T ρ n D ∧ Phybook.propeller_torque.formula Q C_Q ρ n D ∧
    Phybook.spin_rate.formula ω n ∧ Phybook.mechanical_power.formula P_u T v ∧
    Phybook.rotational_power.formula P_s Q ω ∧ η = P_u / P_s

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (η J_p C_T C_Q ρ n D T Q v ω P_u P_s : ℝ),
    assumptions η J_p C_T C_Q ρ n D T Q v ω P_u P_s → formula η J_p C_T C_Q

end Phybook.propeller_efficiency
