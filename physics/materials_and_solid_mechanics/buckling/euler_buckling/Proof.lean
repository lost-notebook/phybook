module

public import physics.materials_and_solid_mechanics.buckling.euler_buckling.Formula

public section

namespace Phybook.euler_buckling

/-- Put the first bending shape into the column's balance equation. -/
theorem proof : statement := by
  rintro P_cr E I L k A ⟨hL, hA, hk, h⟩
  have h1 : P_cr = E * I * k ^ 2 := by
    apply mul_right_cancel₀ hA
    linarith
  unfold formula
  rw [h1, hk]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (P_cr E I L k A : ℝ), assumptions P_cr E I L k A := by
  refine ⟨Real.pi ^ 2, 1, 1, 1, Real.pi, 1, ?_⟩
  norm_num [assumptions]

end Phybook.euler_buckling
