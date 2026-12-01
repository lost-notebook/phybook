module

public import Mathlib
public import physics.electromagnetism.batteries.battery_terminal_voltage.Formula
public import physics.electromagnetism.electric_motors.motor_voltage_balance.Formula
public import physics.electromagnetism.electric_motors.motor_back_emf.Formula
public import physics.classical_mechanics.rotational_motion.spin_rate.Formula
public import physics.electromagnetism.electric_motors.dc_motor_torque.Formula
public import physics.electromagnetism.electric_motors.motor_shaft_torque.Formula
public import physics.fluid_dynamics.propellers.propeller_torque.Formula
public import physics.fluid_dynamics.propellers.propeller_thrust.Formula

@[expose] public section

namespace Phybook.motor_with_propeller_full_power_thrust

/-- The steady spin speed `n` (turns per second) and thrust `T` (N) when the motor is connected
directly to the battery. `a`, `b` and `c` combine the propeller, motor and battery values.
`meta.yaml` lists the meaning and unit of every symbol. -/
def formula (a b c n T C_T C_Q ρ D K_t R r emf τ_f : ℝ) : Prop :=
  a = C_Q * ρ * D ^ 5 ∧ b = 2 * Real.pi * K_t ^ 2 / (R + r) ∧
    c = K_t * emf / (R + r) - τ_f ∧ n = (Real.sqrt (b ^ 2 + 4 * a * c) - b) / (2 * a) ∧
    T = C_T * ρ * n ^ 2 * D ^ 4

/-- Everything the result needs. -/
def assumptions (a b c n T C_T C_Q ρ D K_t R r emf τ_f V i E_b ω τ Q : ℝ) : Prop :=
  0 < C_Q ∧ 0 < ρ ∧ 0 < D ∧ 0 < K_t ∧ 0 < R ∧ 0 ≤ r ∧ 0 ≤ n ∧
    a = C_Q * ρ * D ^ 5 ∧ b = 2 * Real.pi * K_t ^ 2 / (R + r) ∧
    c = K_t * emf / (R + r) - τ_f ∧
    Phybook.battery_terminal_voltage.formula V emf i r ∧
    Phybook.motor_voltage_balance.formula V i R E_b ∧
    Phybook.motor_back_emf.formula E_b K_t ω ∧ Phybook.spin_rate.formula ω n ∧
    Phybook.dc_motor_torque.formula τ K_t i ∧ Phybook.motor_shaft_torque.formula Q τ τ_f ∧
    Phybook.propeller_torque.formula Q C_Q ρ n D ∧
    Phybook.propeller_thrust.formula T C_T ρ n D

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (a b c n T C_T C_Q ρ D K_t R r emf τ_f V i E_b ω τ Q : ℝ),
    assumptions a b c n T C_T C_Q ρ D K_t R r emf τ_f V i E_b ω τ Q → formula a b c n T C_T C_Q ρ D K_t R r emf τ_f

end Phybook.motor_with_propeller_full_power_thrust
