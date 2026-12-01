module

public import Mathlib
public import physics.classical_mechanics.energy.kinetic_energy.Formula
public import physics.classical_mechanics.rotational_motion.rotational_kinetic_energy.Formula
public import physics.classical_mechanics.rotational_motion.rolling_without_slipping.Formula

@[expose] public section

namespace Phybook.bicycle_wheel_rolling_energy

/-- Bicycle wheel: total rolling energy: `K_total = (m + I / R**2) * v**2 / 2`. `K_total`: total
kinetic energy (J); `m`: mass of the wheel (kg); `I`: moment of inertia about its axle (kg*m^2);
`R`: wheel radius (m); `v`: speed of the wheel's centre (m/s). -/
def formula (K_total m I R v : ℝ) : Prop :=
  K_total = (m + I / R ^ 2) * v ^ 2 / 2

/-- Everything the result needs. -/
def assumptions (K_total m I R v ω K_t K_r : ℝ) : Prop :=
  0 < m ∧ 0 < I ∧ 0 < R ∧ Phybook.kinetic_energy.formula K_t m v ∧
    Phybook.rotational_kinetic_energy.formula K_r I ω ∧
    Phybook.rolling_without_slipping.formula v R ω ∧ K_total = K_t + K_r

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (K_total m I R v ω K_t K_r : ℝ),
    assumptions K_total m I R v ω K_t K_r → formula K_total m I R v

end Phybook.bicycle_wheel_rolling_energy
