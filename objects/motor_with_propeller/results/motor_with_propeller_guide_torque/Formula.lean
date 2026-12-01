module

public import Mathlib
public import physics.classical_mechanics.rotational_motion.rotational_second_law.Formula

@[expose] public section

namespace Phybook.motor_with_propeller_guide_torque

/-- Motor with propeller: guide torque: `tau_g = Q`. `tau_g`: size of the guide's torque on the
motor body (N*m); `Q`: size of the air's torque on the propeller (N*m). -/
def formula (τ_g Q : ℝ) : Prop :=
  τ_g = Q

/-- Everything the result needs. -/
def assumptions (τ_g Q τ_m I_r α_r I_b α_b : ℝ) : Prop :=
  0 < I_r ∧ 0 < I_b ∧ α_r = 0 ∧ α_b = 0 ∧
    Phybook.rotational_second_law.formula (τ_m - Q) I_r α_r ∧
    Phybook.rotational_second_law.formula (τ_g - τ_m) I_b α_b

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (τ_g Q τ_m I_r α_r I_b α_b : ℝ),
    assumptions τ_g Q τ_m I_r α_r I_b α_b → formula τ_g Q

end Phybook.motor_with_propeller_guide_torque
