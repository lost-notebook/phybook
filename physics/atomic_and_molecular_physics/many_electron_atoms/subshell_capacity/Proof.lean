module

public import physics.atomic_and_molecular_physics.many_electron_atoms.subshell_capacity.Formula

public section

namespace Phybook.subshell_capacity

/-- Count the orbitals, then include two spin states in each. -/
theorem proof : statement := by
  rintro N_s l n_m ⟨_, h1, h2⟩
  unfold formula
  rw [h2, h1]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (N_s l n_m : ℝ), assumptions N_s l n_m := by
  exact ⟨2, 0, 1, by norm_num [assumptions]⟩

end Phybook.subshell_capacity
