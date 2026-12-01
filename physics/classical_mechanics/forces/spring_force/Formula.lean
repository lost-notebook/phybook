module

public import Mathlib

@[expose] public section

namespace Phybook.spring_force

/-- Hooke's law for a spring: `F = -k * x`. `F`: force from the spring (N); `k`: spring constant
(N/m); `x`: stretch from its natural length, negative when compressed (m). -/
def formula (F k x : ℝ) : Prop :=
  F = -k * x

end Phybook.spring_force
