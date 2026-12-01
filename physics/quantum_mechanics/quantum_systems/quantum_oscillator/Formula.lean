module

public import Mathlib

@[expose] public section

namespace Phybook.quantum_oscillator

/-- Quantum harmonic oscillator: `E_n = (n + 1/2) * hbar * omega`. `E_n`: energy of level n (J);
`n`: level number: 0, 1, 2, ...; `hbar`: reduced Planck constant (J*s); `omega`: classical
angular frequency (rad/s). -/
def formula (E_n n ħ ω : ℝ) : Prop :=
  E_n = (n + 1 / 2) * ħ * ω

end Phybook.quantum_oscillator
