module

public import Mathlib

@[expose] public section

namespace Phybook.magnetic_force_on_charge

/-- Size of the magnetic force on a charge: `F = q * v * B * sin(theta)`. `F`: size of the magnetic
force (N); `q`: size of the charge (C); `v`: speed (m/s); `B`: size of the magnetic field (T);
`theta`: angle between the velocity and the magnetic field (rad). -/
def formula (F q v B θ : ℝ) : Prop :=
  F = q * v * B * Real.sin θ

end Phybook.magnetic_force_on_charge
