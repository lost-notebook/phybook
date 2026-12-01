module

public import Mathlib

@[expose] public section

namespace Phybook.spring_potential_energy

/-- Energy stored in a spring: `U = k * x**2 / 2`. `U`: energy stored in the spring (J); `k`: spring
constant (N/m); `x`: stretch or compression from its natural length (m). -/
def formula (U k x : ℝ) : Prop :=
  U = k * x ^ 2 / 2

end Phybook.spring_potential_energy
