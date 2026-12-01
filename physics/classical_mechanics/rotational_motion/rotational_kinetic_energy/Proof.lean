module

public import physics.classical_mechanics.rotational_motion.rotational_kinetic_energy.Formula

public section

namespace Phybook.rotational_kinetic_energy

/-- Add up the kinetic energy of every particle. -/
theorem proof : statement := by
  rintro K I ω n m r v k ⟨hK, h1, h2, h3⟩
  unfold Phybook.moment_of_inertia.formula at h3
  have h : ∀ j, k j = m j * r j ^ 2 * (ω ^ 2 / 2) := fun j => by
    have e1 := h1 j
    have e2 := h2 j
    unfold Phybook.kinetic_energy.formula at e1
    unfold Phybook.tangential_speed.formula at e2
    rw [e1, e2]
    ring
  unfold formula
  rw [hK, Finset.sum_congr rfl fun j _ => h j, ← Finset.sum_mul, ← h3]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (K I ω : ℝ) (n : ℕ) (m r v k : Fin n → ℝ), assumptions K I ω n m r v k := by
  refine ⟨1 / 2, 1, 1, 1, fun _ => 1, fun _ => 1, fun _ => 1, fun _ => 1 / 2, ?_⟩
  simp [assumptions, Phybook.kinetic_energy.formula, Phybook.tangential_speed.formula,
    Phybook.moment_of_inertia.formula]

end Phybook.rotational_kinetic_energy
