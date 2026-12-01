module

public import physics.fluid_dynamics.jet_and_rocket_propulsion.rocket_equation.Formula

public section

namespace Phybook.rocket_equation

/-- The value `v + v_eq log m` never changes. -/
theorem proof : statement := by
  rintro Δv v_eq m_0 m_1 t v m dv dm ⟨_, hm, hv, hd, he, rfl, rfl, rfl⟩
  have hg : ∀ s, HasDerivAt (fun s => v s + v_eq * Real.log (m s)) 0 s := fun s => by
    convert (hv s).add (((hd s).log (hm s).ne').const_mul v_eq) using 1
    have h1 := (hm s).ne'
    have h2 := he s
    field_simp
    linarith
  have hc := is_const_of_deriv_eq_zero (fun s => (hg s).differentiableAt)
    (fun s => (hg s).deriv) t 0
  unfold formula
  rw [Real.log_div (hm 0).ne' (hm t).ne']
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (Δv v_eq m_0 m_1 t : ℝ) (v m dv dm : ℝ → ℝ), assumptions Δv v_eq m_0 m_1 t v m dv dm := by
  refine ⟨0, 1, 1, 1, 0, fun _ => 0, fun _ => 1, fun _ => 0, fun _ => 0, one_pos,
    fun _ => one_pos, fun s => hasDerivAt_const s 0, fun s => hasDerivAt_const s 1, ?_,
    rfl, rfl, ?_⟩ <;> simp

end Phybook.rocket_equation
