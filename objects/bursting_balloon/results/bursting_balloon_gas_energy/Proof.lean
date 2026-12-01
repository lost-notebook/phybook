module

public import objects.bursting_balloon.results.bursting_balloon_gas_energy.Formula

public section

namespace Phybook.bursting_balloon_gas_energy

/-- Put the sphere's volume and pressure difference into the energy formula. -/
theorem proof : statement := by
  rintro E_x r Δp γ p_1 p_0 V ⟨_, hγ, hV, hd, h⟩
  simp only [Phybook.compressed_gas_energy.formula] at *
  have hg : γ - 1 ≠ 0 := by linarith
  unfold formula
  rw [h, ← hd, hV]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (E_x r Δp γ p_1 p_0 V : ℝ), assumptions E_x r Δp γ p_1 p_0 V := by
  exact ⟨0, 1, 0, 2, 1, 1, _, one_pos, by norm_num, rfl, by norm_num, by
    norm_num [Phybook.compressed_gas_energy.formula]⟩

end Phybook.bursting_balloon_gas_energy
