module

public import physics.quantum_mechanics.quantum_systems.particle_in_box.Formula

public section

namespace Phybook.particle_in_box

/-- Take the sine wave's derivatives and put them into the Schrödinger equation. -/
theorem proof : statement := by
  rintro E_n n ħ m L A k ψ ψ_xx ⟨hm, hL, hn, hA, hk, rfl, ψ_x, h1, h2, h3⟩
  have hπ := Real.pi_pos
  have hk0 : 0 < k := by rw [hk]; positivity
  have hl : ∀ x : ℝ, HasDerivAt (fun x => k * x) k x := fun x => by
    simpa using (hasDerivAt_id x).const_mul k
  have e1 : ψ_x = fun x => A * k * Real.cos (k * x) := funext fun x => by
    rw [(h1 x).unique ((hl x).sin.const_mul A)]
    ring
  subst e1
  have h4 := h3 (Real.pi / 2 / k)
  have hp : k * (Real.pi / 2 / k) = Real.pi / 2 := by field_simp
  rw [(h2 _).unique ((hl _).cos.const_mul (A * k))] at h4
  simp only [hp, Real.sin_pi_div_two] at h4
  have h5 : E_n = ħ ^ 2 * k ^ 2 / (2 * m) := by
    apply mul_right_cancel₀ hA
    linear_combination -h4
  unfold formula
  rw [h5, hk]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (E_n n ħ m L A k : ℝ) (ψ ψ_xx : ℝ → ℝ), assumptions E_n n ħ m L A k ψ ψ_xx := by
  refine ⟨Real.pi ^ 2 / 2, 1, 1, 1, 1, 1, Real.pi, _,
    fun x => -(Real.pi ^ 2) * Real.sin (Real.pi * x), one_pos, one_pos, one_pos, one_ne_zero,
    by norm_num, rfl, fun x => Real.pi * Real.cos (Real.pi * x), fun x => ?_, fun x => ?_,
    fun x => ?_⟩
  · have hl : HasDerivAt (fun x => Real.pi * x) Real.pi x := by
      simpa using (hasDerivAt_id x).const_mul Real.pi
    convert hl.sin.const_mul 1 using 1
    ring
  · have hl : HasDerivAt (fun x => Real.pi * x) Real.pi x := by
      simpa using (hasDerivAt_id x).const_mul Real.pi
    convert hl.cos.const_mul Real.pi using 1
    ring
  · ring

end Phybook.particle_in_box
