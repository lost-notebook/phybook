module

public import Mathlib

@[expose] public section

namespace Phybook.uncertainty_principle

/-- Heisenberg uncertainty principle: `dx * dp >= hbar / 2`. `dx`: standard deviation of position
(m); `dp`: standard deviation of momentum (kg*m/s); `hbar`: reduced Planck constant (J*s). -/
def formula (Δx Δp ħ : ℝ) : Prop :=
  ħ / 2 ≤ Δx * Δp

end Phybook.uncertainty_principle
