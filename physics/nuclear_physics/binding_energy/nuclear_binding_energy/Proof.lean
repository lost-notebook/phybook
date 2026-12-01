module

public import physics.nuclear_physics.binding_energy.nuclear_binding_energy.Formula

public section

namespace Phybook.nuclear_binding_energy

/-- Compare the energy of separate particles with the nucleus's energy. -/
theorem proof : statement := by
  rintro E_b Z m_p N_n m_n m_nuc c_0 E_p E_n E_nuc ⟨h1, h2, h3, h4⟩
  simp only [Phybook.relativistic_energy.formula] at *
  unfold formula
  rw [h4, h1, h2, h3]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (E_b Z m_p N_n m_n m_nuc c_0 E_p E_n E_nuc : ℝ), assumptions E_b Z m_p N_n m_n m_nuc c_0 E_p E_n E_nuc := by
  exact ⟨1, 1, 1, 1, 1, 1, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.relativistic_energy.formula]⟩

end Phybook.nuclear_binding_energy
