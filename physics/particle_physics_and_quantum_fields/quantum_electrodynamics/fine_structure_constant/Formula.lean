module

public import Mathlib

@[expose] public section

namespace Phybook.fine_structure_constant

/-- Fine-structure constant: `alpha = k * e**2 / (hbar * c_0)`. `alpha`: fine-structure constant at
low energy; `k`: Coulomb constant (N*m^2/C^2); `e`: size of an electron's charge (C); `hbar`:
reduced Planck constant (J*s); `c_0`: speed of light in empty space (m/s). -/
def formula (α k e ħ c_0 : ℝ) : Prop :=
  α = k * e ^ 2 / (ħ * c_0)

end Phybook.fine_structure_constant
