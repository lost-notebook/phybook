module

public import Mathlib
public import physics.electromagnetism.electric_motors.motor_back_emf.Formula
public import physics.electromagnetism.electric_motors.motor_voltage_balance.Formula

@[expose] public section

namespace Phybook.motor_steady_current

/-- Motor: steady current: `i = (V - K_t * omega) / R`. `i`: current through the windings (A); `V`:
voltage across the motor (V); `K_t`: torque constant (N*m/A); `omega`: angular speed (rad/s);
`R`: winding resistance (ohm). -/
def formula (i V K_t ω R : ℝ) : Prop :=
  i = (V - K_t * ω) / R

/-- Everything the result needs. -/
def assumptions (i V K_t ω R E_b : ℝ) : Prop :=
  0 < R ∧ 0 < K_t ∧ Phybook.motor_back_emf.formula E_b K_t ω ∧
    Phybook.motor_voltage_balance.formula V i R E_b

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (i V K_t ω R E_b : ℝ),
    assumptions i V K_t ω R E_b → formula i V K_t ω R

end Phybook.motor_steady_current
