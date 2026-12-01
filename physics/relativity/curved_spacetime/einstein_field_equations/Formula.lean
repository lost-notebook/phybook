module

public import Mathlib

@[expose] public section

namespace Phybook.einstein_field_equations

/-- Each component of the Einstein tensor `Ein a b` (1/m²) is `8πG/c₀⁴` times the matching stress-
energy component `T a b` (J/m³). Both use an orthonormal basis. -/
def formula (Ein T : Fin 4 → Fin 4 → ℝ) (G c_0 : ℝ) : Prop :=
  ∀ a b : Fin 4, Ein a b = 8 * Real.pi * G / c_0 ^ 4 * T a b

end Phybook.einstein_field_equations
