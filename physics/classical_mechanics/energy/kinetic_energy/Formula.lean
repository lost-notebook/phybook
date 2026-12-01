module

public import Mathlib

@[expose] public section

namespace Phybook.kinetic_energy

/-- Kinetic energy: `K = m * v**2 / 2`. `K`: kinetic energy (J); `m`: mass (kg); `v`: speed (m/s). -/
def formula (K m v : ℝ) : Prop :=
  K = m * v ^ 2 / 2

end Phybook.kinetic_energy
