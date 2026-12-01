module

public import Mathlib
public import physics.classical_mechanics.rotational_motion.rotational_power.Formula
public import physics.classical_mechanics.rotational_motion.rolling_without_slipping.Formula
public import physics.classical_mechanics.energy.mechanical_power.Formula

@[expose] public section

namespace Phybook.wheel_drive_force

/-- Driving force from engine torque: `F = eta * G * tau_e / R`. `F`: total driving force at the
road (N); `eta`: drivetrain efficiency, from 0 to 1; `G`: engine turns for each wheel turn;
`tau_e`: engine torque (N*m); `R`: wheel radius (m). -/
def formula (F η G τ_e R : ℝ) : Prop :=
  F = η * G * τ_e / R

/-- Everything the result needs. -/
def assumptions (F η G τ_e R ω_e ω_w v P_e P_w : ℝ) : Prop :=
  0 < R ∧ 0 < ω_w ∧ 0 < G ∧ ω_e = G * ω_w ∧ P_w = η * P_e ∧
    Phybook.rotational_power.formula P_e τ_e ω_e ∧ Phybook.rolling_without_slipping.formula v R ω_w ∧
    Phybook.mechanical_power.formula P_w F v

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (F η G τ_e R ω_e ω_w v P_e P_w : ℝ),
    assumptions F η G τ_e R ω_e ω_w v P_e P_w → formula F η G τ_e R

end Phybook.wheel_drive_force
