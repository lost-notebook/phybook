module

public import Mathlib

@[expose] public section

namespace Phybook.molecular_rotation

/-- Rotational energy of a simple molecule: `E_l = l * (l + 1) * hbar**2 / (2 * I)`. `E_l`:
rotational energy (J); `l`: rotation number: 0, 1, 2, ...; `hbar`: reduced Planck constant
(J*s); `I`: molecule's moment of inertia (kg*m^2). -/
def formula (E_l l ħ I : ℝ) : Prop :=
  E_l = l * (l + 1) * ħ ^ 2 / (2 * I)

end Phybook.molecular_rotation
