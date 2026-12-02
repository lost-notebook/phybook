module

public import Mathlib

@[expose] public section

namespace Phybook.qubit_probabilities

/-- Measurement chances for a qubit: `P_0 = a**2; P_1 = b**2`. `P_0`: chance of measuring 0; `P_1`:
chance of measuring 1; `a`: size of the amplitude for 0; `b`: size of the amplitude for 1. -/
def formula (P_0 P_1 a b : ℝ) : Prop :=
  P_0 = a ^ 2 ∧ P_1 = b ^ 2

end Phybook.qubit_probabilities
