module

public import Mathlib
public import physics.classical_mechanics.energy.kinetic_energy.Formula
public import physics.classical_mechanics.energy.gravitational_potential_energy.Formula
public import physics.classical_mechanics.energy.mechanical_energy_conservation.Formula

@[expose] public section

namespace Phybook.playground_swing_speed

/-- Swing: speed at the lowest point: `v = sqrt(2 * g * L * (1 - cos(theta_0)))`. `v`: speed at the
lowest point (m/s); `g`: strength of gravity (m/s^2); `L`: distance from the pivot to the centre
of mass (m); `theta_0`: largest angle from vertical (rad). -/
def formula (v g L θ_0 : ℝ) : Prop :=
  v = Real.sqrt (2 * g * L * (1 - Real.cos θ_0))

/-- Everything the result needs. -/
def assumptions (v g L θ_0 m K_i U_i K_f U_f : ℝ) : Prop :=
  0 < m ∧ 0 ≤ v ∧ Phybook.kinetic_energy.formula K_i m 0 ∧ Phybook.kinetic_energy.formula K_f m v ∧
    Phybook.gravitational_potential_energy.formula U_i m g (L - L * Real.cos θ_0) ∧
    Phybook.gravitational_potential_energy.formula U_f m g 0 ∧
    Phybook.mechanical_energy_conservation.formula K_i U_i K_f U_f

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (v g L θ_0 m K_i U_i K_f U_f : ℝ),
    assumptions v g L θ_0 m K_i U_i K_f U_f → formula v g L θ_0

end Phybook.playground_swing_speed
