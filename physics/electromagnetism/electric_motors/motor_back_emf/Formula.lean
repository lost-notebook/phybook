module

public import Mathlib
public import physics.electromagnetism.electric_motors.dc_motor_torque.Formula
public import physics.electromagnetism.circuits.electrical_power.Formula
public import physics.classical_mechanics.rotational_motion.rotational_power.Formula

@[expose] public section

namespace Phybook.motor_back_emf

/-- Motor back-EMF: `E_b = K_t * omega`. `E_b`: back-EMF, the opposing voltage made by the motor
(V); `K_t`: torque constant (N*m/A); `omega`: angular speed (rad/s). -/
def formula (E_b K_t ω : ℝ) : Prop :=
  E_b = K_t * ω

/-- Everything the result needs. -/
def assumptions (E_b K_t ω i τ : ℝ) : Prop :=
  i ≠ 0 ∧ 0 < K_t ∧ Phybook.dc_motor_torque.formula τ K_t i ∧
    Phybook.electrical_power.formula (E_b * i) E_b i ∧
    Phybook.rotational_power.formula (E_b * i) τ ω

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (E_b K_t ω i τ : ℝ),
    assumptions E_b K_t ω i τ → formula E_b K_t ω

end Phybook.motor_back_emf
