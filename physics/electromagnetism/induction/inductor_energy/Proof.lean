module

public import physics.electromagnetism.induction.inductor_energy.Formula

public section

namespace Phybook.inductor_energy

/-- Energy depends only on the final current, so use a current that rises by 1 A each second.
Then time and current have the same value, and an integral adds up the power. -/
theorem proof : statement := by
  rintro U L i V ⟨_, _, h1, hU⟩
  have h : (fun j : ℝ => V 1 j * j) = fun j : ℝ => L * j := by
    funext j
    have e := h1 1 j
    unfold Phybook.inductance.formula at e
    rw [e, mul_one]
  unfold formula
  rw [hU, h, intervalIntegral.integral_const_mul, integral_id]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (U L i : ℝ) (V : ℝ → ℝ → ℝ), assumptions U L i V := by
  refine ⟨_, 1, 1, fun x _ => x, one_pos, zero_le_one, fun x j => ?_, rfl⟩
  simp [Phybook.inductance.formula]

end Phybook.inductor_energy
