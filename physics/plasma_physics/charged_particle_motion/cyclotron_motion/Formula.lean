module

public import Mathlib
public import physics.electromagnetism.magnetism.magnetic_force_on_charge.Formula
public import physics.classical_mechanics.dynamics.centripetal_force.Formula
public import physics.classical_mechanics.rotational_motion.tangential_speed.Formula

@[expose] public section

namespace Phybook.cyclotron_motion

/-- Circular motion in a magnetic field: `omega_c = q * B / m; r_c = m * v / (q * B)`. `omega_c`:
size of the angular frequency (rad/s); `q`: size of the charge (C); `B`: size of the magnetic
field (T); `m`: particle mass (kg); `r_c`: radius of the circle (gyroradius) (m); `v`: speed at
right angles to the field (m/s). -/
def formula (ω_c q B m r_c v : ℝ) : Prop :=
  ω_c = q * B / m ∧ r_c = m * v / (q * B)

/-- Everything the result needs. -/
def assumptions (ω_c q B m r_c v F : ℝ) : Prop :=
  0 < q ∧ 0 < B ∧ 0 < m ∧ 0 < r_c ∧ 0 < v ∧
    Phybook.magnetic_force_on_charge.formula F q v B (Real.pi / 2) ∧
    Phybook.centripetal_force.formula F m v r_c ∧ Phybook.tangential_speed.formula v r_c ω_c

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (ω_c q B m r_c v F : ℝ),
    assumptions ω_c q B m r_c v F → formula ω_c q B m r_c v

end Phybook.cyclotron_motion
