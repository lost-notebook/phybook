module

public import physics.waves_and_acoustics.wave_motion.wave_equation.Formula

public section

namespace Phybook.wave_equation

/-- Take derivatives of both moving shapes with the chain rule. -/
theorem proof : statement := by
  rintro y_tt y_xx v y y_t y_x g g₁ g₂ h h₁ h₂ ⟨_, hy, hg, hg₁, hh, hh₁, ht, htt, hx, hxx⟩ x t
  have at_ : ∀ x t : ℝ, HasDerivAt (fun s => x - v * s) (-v) t := fun x t => by
    simpa using ((hasDerivAt_id t).const_mul v).const_sub x
  have bt : ∀ x t : ℝ, HasDerivAt (fun s => x + v * s) v t := fun x t => by
    simpa using ((hasDerivAt_id t).const_mul v).const_add x
  have ax : ∀ x t : ℝ, HasDerivAt (fun z => z - v * t) 1 x := fun x t => by
    simpa using (hasDerivAt_id x).sub_const (v * t)
  have bx : ∀ x t : ℝ, HasDerivAt (fun z => z + v * t) 1 x := fun x t => by
    simpa using (hasDerivAt_id x).add_const (v * t)
  obtain rfl : y = fun x t => g (x - v * t) + h (x + v * t) := by
    funext x t
    exact hy x t
  have e1 : y_t = fun x t => g₁ (x - v * t) * -v + h₁ (x + v * t) * v := by
    funext x t
    exact (ht x t).unique (((hg _).comp t (at_ x t)).add ((hh _).comp t (bt x t)))
  have e2 : y_x = fun x t => g₁ (x - v * t) * 1 + h₁ (x + v * t) * 1 := by
    funext x t
    exact (hx x t).unique (((hg _).comp x (ax x t)).add ((hh _).comp x (bx x t)))
  subst e1 e2
  have e3 := (htt x t).unique
    ((((hg₁ _).comp t (at_ x t)).mul_const (-v)).add (((hh₁ _).comp t (bt x t)).mul_const v))
  have e4 := (hxx x t).unique
    ((((hg₁ _).comp x (ax x t)).mul_const 1).add (((hh₁ _).comp x (bx x t)).mul_const 1))
  rw [e3, e4]
  ring

/-- A standing wave meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (y_tt y_xx : ℝ → ℝ → ℝ) (v : ℝ) (y y_t y_x : ℝ → ℝ → ℝ)
    (g g₁ g₂ h h₁ h₂ : ℝ → ℝ), assumptions y_tt y_xx v y y_t y_x g g₁ g₂ h h₁ h₂ := by
  refine ⟨fun x t => -(2 * Real.sin x * Real.cos t), fun x t => -(2 * Real.sin x * Real.cos t), 1,
    fun x t => 2 * Real.sin x * Real.cos t, fun x t => -(2 * Real.sin x * Real.sin t),
    fun x t => 2 * Real.cos x * Real.cos t,
    Real.sin, Real.cos, fun u => -Real.sin u, Real.sin, Real.cos, fun u => -Real.sin u,
    one_pos, ?_, Real.hasDerivAt_sin, Real.hasDerivAt_cos, Real.hasDerivAt_sin,
    Real.hasDerivAt_cos, ?_, ?_, ?_, ?_⟩
  · intro x t
    simp only [one_mul, Real.sin_sub, Real.sin_add]
    ring
  · intro x t
    simpa using (Real.hasDerivAt_cos t).const_mul (2 * Real.sin x)
  · intro x t
    convert (Real.hasDerivAt_sin t).const_mul (-(2 * Real.sin x)) using 1
    · funext s
      ring
    · ring
  · intro x t
    simpa using ((Real.hasDerivAt_sin x).const_mul 2).mul_const (Real.cos t)
  · intro x t
    convert ((Real.hasDerivAt_cos x).const_mul 2).mul_const (Real.cos t) using 1
    ring

-- the standing wave satisfies the equation but is not any single travelling shape
theorem standing_not_travelling : ¬ ∃ (g : ℝ → ℝ) (v : ℝ),
    ∀ x t : ℝ, 2 * Real.sin x * Real.cos t = g (x - v * t) := by
  rintro ⟨g, v, hg⟩
  have h0 := hg (Real.pi / 2 + v * (Real.pi / 2)) (Real.pi / 2)
  have h1 := hg (Real.pi / 2) 0
  simp at h0 h1
  rw [← h0] at h1
  norm_num at h1

end Phybook.wave_equation
