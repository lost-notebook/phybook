module

public import Mathlib

@[expose] public section

namespace Phybook.conductance_quantum

/-- Conductance of a perfect nanowire: `G = 2 * e**2 * M / h`. `G`: electrical conductance (S); `e`:
elementary charge (C); `M`: number of channels the electrons can travel in; `h`: Planck constant
(J*s). -/
def formula (G e M h : ℝ) : Prop :=
  G = 2 * e ^ 2 * M / h

end Phybook.conductance_quantum
