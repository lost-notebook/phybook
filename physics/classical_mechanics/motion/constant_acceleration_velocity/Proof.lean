module

public import physics.classical_mechanics.motion.constant_acceleration_velocity.Formula

public section

namespace Phybook.constant_acceleration_velocity

/-- The derivative of `vel s - a * s` is zero, so it never changes. -/
theorem proof : statement := by
  rintro v v_0 a t vel ⟨h, h0, hv⟩
  unfold Phybook.instantaneous_acceleration.formula at h
  have hd : ∀ s : ℝ, HasDerivAt (fun s => vel s - a * s) 0 s := fun s => by
    convert (h s).sub ((hasDerivAt_id s).const_mul a) using 1
    · funext y
      simp
    · simp
  have hc := is_const_of_deriv_eq_zero (fun s => (hd s).differentiableAt) (fun s => (hd s).deriv) t 0
  simp only [mul_zero, sub_zero] at hc
  unfold formula
  rw [hv, ← h0]
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (v v_0 a t : ℝ) (vel : ℝ → ℝ), assumptions v v_0 a t vel := by
  refine ⟨1, 0, 1, 1, fun s => s, ?_, rfl, rfl⟩
  exact fun s => hasDerivAt_id s

end Phybook.constant_acceleration_velocity
