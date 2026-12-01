module

public import Mathlib
public import physics.materials_and_solid_mechanics.diffusion.fick_first_law.Formula

@[expose] public section

namespace Phybook.fick_second_law

/-- Fick's second law: `c_t = D * c_xx`. `c_t`: rate of change of concentration over time
(mol/(m^3*s)); `D`: constant diffusion coefficient (m^2/s); `c_xx`: second rate of change of
concentration with position (mol/m^5). -/
def formula (c_t : ℝ) (D : ℝ) (c_xx : ℝ) : Prop :=
  c_t = D * c_xx

/-- Everything the result needs. -/
def assumptions (c_t : ℝ) (D : ℝ) (c_xx : ℝ) (x J_x : ℝ) (J c_x : ℝ → ℝ) : Prop :=
  0 < D ∧ (∀ z, Phybook.fick_first_law.formula (J z) D (c_x z)) ∧
    HasDerivAt c_x c_xx x ∧ HasDerivAt J J_x x ∧ c_t = -J_x

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (c_t : ℝ) (D : ℝ) (c_xx : ℝ) (x J_x : ℝ) (J c_x : ℝ → ℝ),
    assumptions c_t D c_xx x J_x J c_x → formula c_t D c_xx

end Phybook.fick_second_law
