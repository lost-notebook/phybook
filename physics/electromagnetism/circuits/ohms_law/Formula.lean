module

public import Mathlib

@[expose] public section

namespace Phybook.ohms_law

/-- Ohm's law: `V = i * R`. `V`: voltage across the resistor (V); `i`: current through the resistor
(A); `R`: resistance (ohm). -/
def formula (V i R : ℝ) : Prop :=
  V = i * R

end Phybook.ohms_law
