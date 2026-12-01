module

public import physics.classical_mechanics.rotational_motion.parallel_axis_theorem.Formula

public section

namespace Phybook.parallel_axis_theorem

/-- Expand the squared distances. The middle term is zero because positions are measured from the
centre of mass. -/
theorem proof : statement := by
  rintro I I_cm M d n m x y r r_cm ⟨_, hM, hx, hrc, hr, h1, h2⟩
  unfold Phybook.moment_of_inertia.formula at h1 h2
  have h : ∀ j, m j * r j ^ 2 =
      m j * r_cm j ^ 2 + m j * d ^ 2 - 2 * d * (m j * x j) := fun j => by
    rw [hr, hrc]
    ring
  unfold formula
  rw [h1, h2, hM, Finset.sum_congr rfl fun j _ => h j, Finset.sum_sub_distrib,
    Finset.sum_add_distrib, ← Finset.mul_sum, hx, Finset.sum_mul]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (I I_cm M d : ℝ) (n : ℕ) (m x y r r_cm : Fin n → ℝ), assumptions I I_cm M d n m x y r r_cm := by
  refine ⟨1, 0, 1, 1, 1, fun _ => 1, fun _ => 0, fun _ => 0, fun _ => 1, fun _ => 0, ?_⟩
  simp [assumptions, Phybook.moment_of_inertia.formula]

end Phybook.parallel_axis_theorem
