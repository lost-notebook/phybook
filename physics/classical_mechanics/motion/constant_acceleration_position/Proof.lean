module

public import physics.classical_mechanics.motion.constant_acceleration_position.Formula

public section

namespace Phybook.constant_acceleration_position

/-- The difference between the position and the formula has a derivative of zero, so it never changes. -/
theorem proof : statement := by
  rintro x x_0 v_0 a t pos vel ⟨h, hv, h0, hx⟩
  unfold Phybook.instantaneous_velocity.formula at h
  unfold Phybook.constant_acceleration_velocity.formula at hv
  have hd : ∀ s : ℝ, HasDerivAt (fun s => pos s - (v_0 * s + a * s ^ 2 / 2)) 0 s := fun s => by
    have h1 := ((hasDerivAt_id s).const_mul v_0).add
      ((((hasDerivAt_id s).pow 2).const_mul a).div_const 2)
    convert (h s).sub h1 using 1
    · funext y
      simp
    · rw [hv s]
      simp
      ring
  have hc := is_const_of_deriv_eq_zero (fun s => (hd s).differentiableAt) (fun s => (hd s).deriv) t 0
  simp at hc
  unfold formula
  rw [hx, ← h0]
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (x x_0 v_0 a t : ℝ) (pos vel : ℝ → ℝ), assumptions x x_0 v_0 a t pos vel := by
  refine ⟨0, 0, 1, 0, 0, fun s => s, fun _ => 1, fun s => hasDerivAt_id s, fun s => ?_, rfl, rfl⟩
  simp [Phybook.constant_acceleration_velocity.formula]

end Phybook.constant_acceleration_position
