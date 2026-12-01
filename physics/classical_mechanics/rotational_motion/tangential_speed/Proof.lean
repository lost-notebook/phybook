module

public import physics.classical_mechanics.rotational_motion.tangential_speed.Formula

public section

namespace Phybook.tangential_speed

/-- Take the derivative of the arc length, `r * θ`. -/
theorem proof : statement := by
  rintro v r ω t θ ang s vel ⟨_, rfl, h1, h2, rfl, rfl⟩
  exact (h2 t).unique ((h1 t).const_mul r)

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (v r ω t : ℝ) (θ ang s vel : ℝ → ℝ), assumptions v r ω t θ ang s vel := by
  refine ⟨1, 1, 1, 0, fun u => u, fun _ => 1, _, fun _ => 1, one_pos, rfl,
    fun u => hasDerivAt_id u, fun u => ?_, rfl, rfl⟩
  simp only [one_mul]
  exact hasDerivAt_id u

end Phybook.tangential_speed
