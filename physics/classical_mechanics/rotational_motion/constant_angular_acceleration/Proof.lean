module

public import physics.classical_mechanics.rotational_motion.constant_angular_acceleration.Formula
public import physics.classical_mechanics.motion.constant_acceleration_velocity.Proof
public import physics.classical_mechanics.motion.constant_acceleration_position.Proof

public section

namespace Phybook.constant_angular_acceleration

/-- Angles follow the same equations as positions, so reuse those proofs. -/
theorem proof : statement := by
  rintro ω ω_0 α t θ θ_0 ang vel ⟨h1, h2, ha, hv, hω, hθ⟩
  have key : ∀ s : ℝ, Phybook.constant_acceleration_velocity.formula (vel s) ω_0 α s := fun s =>
    Phybook.constant_acceleration_velocity.proof (vel s) ω_0 α s vel ⟨h2, hv, rfl⟩
  refine ⟨?_, ?_⟩
  · rw [hω]
    exact key t
  · exact Phybook.constant_acceleration_position.proof θ θ_0 ω_0 α t ang vel ⟨h1, key, ha, hθ⟩

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (ω ω_0 α t θ θ_0 : ℝ) (ang vel : ℝ → ℝ), assumptions ω ω_0 α t θ θ_0 ang vel := by
  refine ⟨1, 1, 0, 0, 0, 0, fun s => s, fun _ => 1, fun s => hasDerivAt_id s, fun s => ?_,
    rfl, rfl, rfl, rfl⟩
  simpa using hasDerivAt_const s (1 : ℝ)

end Phybook.constant_angular_acceleration
