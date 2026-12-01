module

public import Mathlib

@[expose] public section

namespace Phybook.youngs_modulus

/-- Hooke's law for materials: `sigma = E * eps`. `sigma`: normal stress (Pa); `E`: measured Young's
modulus (Pa); `eps`: strain in the same direction. -/
def formula (σ E ε : ℝ) : Prop :=
  σ = E * ε

end Phybook.youngs_modulus
