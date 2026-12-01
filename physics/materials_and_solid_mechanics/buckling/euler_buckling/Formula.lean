module

public import Mathlib

@[expose] public section

namespace Phybook.euler_buckling

/-- Euler buckling: `P_cr = pi**2 * E * I / L**2`. `P_cr`: ideal buckling load (N); `E`: Young's
modulus (Pa); `I`: smallest second moment of area (m^4); `L`: length between the ends (m). -/
def formula (P_cr E I L : ℝ) : Prop :=
  P_cr = Real.pi ^ 2 * E * I / L ^ 2

/-- Everything the result needs. -/
def assumptions (P_cr E I L k A : ℝ) : Prop :=
  0 < L ∧ A ≠ 0 ∧ k = Real.pi / L ∧ E * I * (-(A * k ^ 2)) = -(P_cr * A)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (P_cr E I L k A : ℝ),
    assumptions P_cr E I L k A → formula P_cr E I L

end Phybook.euler_buckling
