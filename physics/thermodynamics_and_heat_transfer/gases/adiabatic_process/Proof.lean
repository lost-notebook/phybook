module

public import physics.thermodynamics_and_heat_transfer.gases.adiabatic_process.Formula

public section

namespace Phybook.adiabatic_process

/-- The energy balance and gas law show that `log T + (γ - 1) log V` never changes. -/
theorem proof : statement := by
  rintro p_1 V_1 γ p_2 V_2 n R C_v t_1 t_2 p V T dV dT
    ⟨hn, hR, hγ, hC, hV, hT, hdV, hdT, he, hg, rfl, rfl, rfl, rfl⟩
  have hγ' : γ - 1 ≠ 0 := by linarith
  have hnR : n * R ≠ 0 := (mul_pos hn hR).ne'
  have hb : ∀ t, dT t * V t = -((γ - 1) * T t * dV t) := fun t => by
    have e1 := he t
    have e2 := hg t
    unfold Phybook.ideal_gas_law.formula at e2
    have e3 : n * R * dT t = -((γ - 1) * (p t * dV t)) := by
      rw [hC] at e1
      field_simp at e1
      linarith
    apply mul_left_cancel₀ hnR
    linear_combination V t * e3 - (γ - 1) * dV t * e2
  have hd : ∀ t, HasDerivAt (fun t => Real.log (T t) + (γ - 1) * Real.log (V t)) 0 t := fun t => by
    convert ((hdT t).log (hT t).ne').add (((hdV t).log (hV t).ne').const_mul (γ - 1)) using 1
    have e := hb t
    have h1 := (hT t).ne'
    have h2 := (hV t).ne'
    field_simp
    linarith
  have hc := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt)
    (fun t => (hd t).deriv) t_1 t_2
  have key : ∀ t, p t * V t ^ γ =
      n * R * Real.exp (Real.log (T t) + (γ - 1) * Real.log (V t)) := fun t => by
    have e := hg t
    unfold Phybook.ideal_gas_law.formula at e
    have hp : V t ^ γ = V t ^ (γ - 1) * V t := by
      rw [← Real.rpow_add_one (hV t).ne']
      ring_nf
    rw [Real.exp_add, Real.exp_log (hT t), mul_comm (γ - 1), ← Real.rpow_def_of_pos (hV t), hp]
    linear_combination V t ^ (γ - 1) * e
  unfold formula
  rw [key, key]
  exact congrArg (fun x => n * R * Real.exp x) hc

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (p_1 V_1 γ p_2 V_2 n R C_v t_1 t_2 : ℝ) (p V T dV dT : ℝ → ℝ), assumptions p_1 V_1 γ p_2 V_2 n R C_v t_1 t_2 p V T dV dT := by
  refine ⟨1, 1, 2, 1, 1, 1, 1, 1, 0, 0, fun _ => 1, fun _ => 1, fun _ => 1, fun _ => 0,
    fun _ => 0, ?_⟩
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun _ => one_pos,
    fun _ => one_pos, fun t => hasDerivAt_const t 1, fun t => hasDerivAt_const t 1, ?_, ?_,
    rfl, rfl, rfl, rfl⟩ <;> intro t <;> norm_num [Phybook.ideal_gas_law.formula]

end Phybook.adiabatic_process
