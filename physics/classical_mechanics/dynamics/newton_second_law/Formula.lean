module

public import Mathlib

@[expose] public section

namespace Phybook.newton_second_law

/-- Newton's second law: `F_net = m * a`. `F_net`: net outside force along one direction (N); `m`:
mass (kg); `a`: acceleration along the same direction (m/s^2). -/
def formula (F m a : ℝ) : Prop :=
  F = m * a

end Phybook.newton_second_law
