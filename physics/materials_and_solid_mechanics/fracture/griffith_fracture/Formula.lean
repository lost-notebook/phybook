module

public import Mathlib

@[expose] public section

namespace Phybook.griffith_fracture

/-- Griffith's fracture stress: `sigma_f = sqrt(2 * E * gam_s / (pi * a))`. `sigma_f`: stress where
the crack can start growing (Pa); `E`: Young's modulus (Pa); `gam_s`: energy needed to make each
square metre of new surface (J/m^2); `a`: half the length of a crack inside the plate (m). -/
def formula (σ_f E γ_s a : ℝ) : Prop :=
  σ_f = Real.sqrt (2 * E * γ_s / (Real.pi * a))

/-- Everything the result needs. -/
def assumptions (σ_f E γ_s a : ℝ) : Prop :=
  0 < E ∧ 0 < γ_s ∧ 0 < a ∧ 0 ≤ σ_f ∧
    HasDerivAt (fun s => 4 * γ_s * s - Real.pi * σ_f ^ 2 / E * s ^ 2) 0 a

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (σ_f E γ_s a : ℝ),
    assumptions σ_f E γ_s a → formula σ_f E γ_s a

end Phybook.griffith_fracture
