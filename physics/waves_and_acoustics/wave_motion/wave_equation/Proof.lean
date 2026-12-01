module

public import physics.waves_and_acoustics.wave_motion.wave_equation.Formula

public section

namespace Phybook.wave_equation

/-- Take derivatives in time and space with the chain rule. -/
theorem proof : statement := by
  rintro y_tt y_xx v y_t y_x g g₁ g₂ ⟨h1, h2, ht, htt, hx, hxx⟩ x t
  have lt : ∀ x t : ℝ, HasDerivAt (fun s => x - v * s) (-v) t := fun x t => by
    simpa using ((hasDerivAt_id t).const_mul v).const_sub x
  have lx : ∀ x t : ℝ, HasDerivAt (fun z => z - v * t) 1 x := fun x t => by
    simpa using (hasDerivAt_id x).sub_const (v * t)
  have e1 : y_t = fun x t => g₁ (x - v * t) * -v := by
    funext x t
    exact (ht x t).unique ((h1 _).comp t (lt x t))
  have e2 : y_x = fun x t => g₁ (x - v * t) * 1 := by
    funext x t
    exact (hx x t).unique ((h1 _).comp x (lx x t))
  subst e1 e2
  have e3 := (htt x t).unique (((h2 _).comp t (lt x t)).mul_const (-v))
  have e4 := (hxx x t).unique (((h2 _).comp x (lx x t)).mul_const 1)
  rw [e3, e4]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (y_tt y_xx : ℝ → ℝ → ℝ) (v : ℝ) (y_t y_x : ℝ → ℝ → ℝ) (g g₁ g₂ : ℝ → ℝ), assumptions y_tt y_xx v y_t y_x g g₁ g₂ := by
  refine ⟨fun _ _ => 0, fun _ _ => 0, 1, fun _ _ => 0, fun _ _ => 0, fun _ => 0, fun _ => 0,
    fun _ => 0, ?_⟩
  simp [assumptions, hasDerivAt_const]

end Phybook.wave_equation
