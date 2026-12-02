module

public import physics.quantum_mechanics.quantum_information.qubit_register_states.Formula

public section

namespace Phybook.qubit_register_states

/-- Each qubit added doubles the size of the state space. -/
theorem proof : statement := by
  rintro N_s n d ⟨h0, hs, hN⟩
  subst hN
  unfold formula
  induction n with
  | zero => simp [h0]
  | succ k ih => rw [hs, ih, pow_succ]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (N_s : ℝ) (n : ℕ) (d : ℕ → ℝ), assumptions N_s n d := by
  exact ⟨1, 0, fun k => 2 ^ k, by simp [assumptions, pow_succ]⟩

end Phybook.qubit_register_states
