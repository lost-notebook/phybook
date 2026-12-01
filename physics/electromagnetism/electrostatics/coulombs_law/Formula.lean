module

public import Mathlib

@[expose] public section

namespace Phybook.coulombs_law

/-- Coulomb's law: `F = k * q_1 * q_2 / r**2`. `F`: force between the charges, positive when they
push apart (N); `k`: Coulomb constant (N*m^2/C^2); `q_1`: first charge (C); `q_2`: second charge
(C); `r`: distance between the charges (m). -/
def formula (F k q_1 q_2 r : ℝ) : Prop :=
  F = k * q_1 * q_2 / r ^ 2

end Phybook.coulombs_law
