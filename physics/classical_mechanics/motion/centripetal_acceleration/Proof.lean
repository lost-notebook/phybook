module

public import physics.classical_mechanics.motion.centripetal_acceleration.Formula

public section

namespace Phybook.centripetal_acceleration

/-- Take derivatives of the circular motion, then compare the sizes of the velocity and acceleration. -/
theorem proof : statement := by
  rintro a_c v r ω x y v_x v_y a_x a_y ⟨hr, ha, rfl, rfl, hx, hy, hvx, hvy, hv, hac⟩
  have hl : ∀ t : ℝ, HasDerivAt (fun t => ω * t) ω t := fun t => by
    simpa using (hasDerivAt_id t).const_mul ω
  have e1 : v_x = fun t => -(r * ω) * Real.sin (ω * t) := funext fun t => by
    rw [(hx t).unique ((hl t).cos.const_mul r)]
    ring
  have e2 : v_y = fun t => r * ω * Real.cos (ω * t) := funext fun t => by
    rw [(hy t).unique ((hl t).sin.const_mul r)]
    ring
  subst e1 e2
  have e3 := (hvx 0).unique ((hl 0).sin.const_mul (-(r * ω)))
  have e4 := (hvy 0).unique ((hl 0).cos.const_mul (r * ω))
  have h1 := hv 0
  have h2 := hac 0
  rw [e3, e4] at h2
  simp at h1 h2
  have h3 : a_c = r * ω ^ 2 := by
    have h4 : a_c ^ 2 = (r * ω ^ 2) ^ 2 := by rw [h2]; ring
    exact (pow_left_inj₀ ha (by positivity) two_ne_zero).mp h4
  unfold formula
  rw [h3, h1]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (a_c v r ω : ℝ) (x y v_x v_y a_x a_y : ℝ → ℝ), assumptions a_c v r ω x y v_x v_y a_x a_y := by
  refine ⟨0, 0, 1, 0, _, _, fun _ => 0, fun _ => 0, fun _ => 0, fun _ => 0,
    by norm_num, le_rfl, rfl, rfl, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intro t <;>
    simp [hasDerivAt_const]

end Phybook.centripetal_acceleration
