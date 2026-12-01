module

public import Mathlib

@[expose] public section

namespace Phybook.kirchhoff_voltage_law

/-- The voltage rises `v j` (V) around a loop add up to zero. Voltage drops are negative. -/
def formula {n : ℕ} (v : Fin n → ℝ) : Prop :=
  ∑ j, v j = 0

end Phybook.kirchhoff_voltage_law
