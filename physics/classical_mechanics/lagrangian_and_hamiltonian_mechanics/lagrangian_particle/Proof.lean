module

public import physics.classical_mechanics.lagrangian_and_hamiltonian_mechanics.lagrangian_particle.Formula

public section

namespace Phybook.lagrangian_particle

/-- Use the Lagrangian's derivatives in the Euler–Lagrange equation. -/
theorem proof : statement := by
  rintro m a dU_dx t x₀ v₀ v U p L_x ⟨_, _, hv, hU, _, hL, hp, he⟩
  have h1 := hp.unique (hv.const_mul m)
  have h2 := hL.unique (hU.const_sub (m * v₀ ^ 2 / 2))
  unfold formula
  rw [← h1, he, h2]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (m a dU_dx t x₀ v₀ : ℝ) (v U : ℝ → ℝ) (p L_x : ℝ), assumptions m a dU_dx t x₀ v₀ v U p L_x := by
  refine ⟨1, 0, 0, 0, 0, 0, fun _ => 0, fun _ => 0, 0, 0, one_pos, rfl,
    hasDerivAt_const _ _, hasDerivAt_const _ _, fun w => ?_, ?_, ?_, rfl⟩
  · have h := ((hasDerivAt_pow 2 w).div_const 2)
    convert h using 1
    · funext u
      simp
    · simp
  · simpa using hasDerivAt_const (0 : ℝ) (0 : ℝ)
  · simpa using hasDerivAt_const (0 : ℝ) (0 : ℝ)

end Phybook.lagrangian_particle
