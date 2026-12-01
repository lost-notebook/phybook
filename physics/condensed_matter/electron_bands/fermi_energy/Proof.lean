module

public import physics.condensed_matter.electron_bands.fermi_energy.Formula

public section

namespace Phybook.fermi_energy

/-- Find the highest filled wave number from the number of electrons. -/
theorem proof : statement := by
  rintro E_F ħ n m_e k ⟨_, hk, h1, h2⟩
  have hp := Real.pi_ne_zero
  have h3 : 3 * Real.pi ^ 2 * n = k ^ (3 : ℝ) := by
    rw [h1]
    norm_cast
    field_simp
  have h4 : (3 * Real.pi ^ 2 * n) ^ (2 / 3 : ℝ) = k ^ 2 := by
    rw [h3, ← Real.rpow_mul hk.le]
    norm_num
  unfold formula
  rw [h4, h2]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (E_F ħ n m_e k : ℝ), assumptions E_F ħ n m_e k := by
  exact ⟨_, 1, _, 1, 1, one_pos, one_pos, rfl, rfl⟩

end Phybook.fermi_energy
