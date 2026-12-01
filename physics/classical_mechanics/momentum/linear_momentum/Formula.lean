module

public import Mathlib

@[expose] public section

namespace Phybook.linear_momentum

/-- Momentum: `p = m * v`. `p`: momentum along one direction (kg*m/s); `m`: mass (kg); `v`: velocity
along the same direction (m/s). -/
def formula (p m v : ℝ) : Prop :=
  p = m * v

end Phybook.linear_momentum
