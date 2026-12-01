module

public import physics.classical_mechanics.oscillations.simple_harmonic_motion.Formula

public section

namespace Phybook.simple_harmonic_motion

/-- Take the derivative of the position twice. -/
theorem proof : statement := by
  rintro a ω x v A φ ⟨rfl, hx, hv⟩ t
  have hl : ∀ t : ℝ, HasDerivAt (fun t => ω * t + φ) ω t := fun t => by
    simpa using ((hasDerivAt_id t).const_mul ω).add_const φ
  have e : v = fun t => -(A * ω) * Real.sin (ω * t + φ) := funext fun t => by
    rw [(hx t).unique ((hl t).cos.const_mul A)]
    ring
  subst e
  rw [(hv t).unique ((hl t).sin.const_mul (-(A * ω)))]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (a : ℝ → ℝ) (ω : ℝ) (x v : ℝ → ℝ) (A φ : ℝ), assumptions a ω x v A φ := by
  refine ⟨fun _ => 0, 1, _, fun _ => 0, 0, 0, rfl, fun t => ?_, fun t => hasDerivAt_const t 0⟩
  simpa using hasDerivAt_const t (0 : ℝ)

end Phybook.simple_harmonic_motion
