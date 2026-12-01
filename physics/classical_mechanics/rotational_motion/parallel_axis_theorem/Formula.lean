module

public import Mathlib
public import physics.classical_mechanics.rotational_motion.moment_of_inertia.Formula

@[expose] public section

namespace Phybook.parallel_axis_theorem

/-- Parallel-axis theorem: `I = I_cm + M * d**2`. `I`: moment of inertia about the new axis
(kg*m^2); `I_cm`: moment of inertia about a parallel axis through the centre of mass (kg*m^2);
`M`: total mass (kg); `d`: distance between the two axes (m). -/
def formula (I I_cm M d : ℝ) : Prop :=
  I = I_cm + M * d ^ 2

/-- Everything the result needs. -/
def assumptions (I I_cm M d : ℝ) (n : ℕ) (m x y r r_cm : Fin n → ℝ) : Prop :=
  (∀ j, 0 < m j) ∧ M = ∑ j, m j ∧ ∑ j, m j * x j = 0 ∧
    (∀ j, r_cm j ^ 2 = x j ^ 2 + y j ^ 2) ∧ (∀ j, r j ^ 2 = (x j - d) ^ 2 + y j ^ 2) ∧
    Phybook.moment_of_inertia.formula I_cm m r_cm ∧ Phybook.moment_of_inertia.formula I m r

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (I I_cm M d : ℝ) (n : ℕ) (m x y r r_cm : Fin n → ℝ),
    assumptions I I_cm M d n m x y r r_cm → formula I I_cm M d

end Phybook.parallel_axis_theorem
