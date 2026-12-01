module

public import physics.nuclear_physics.fission.fission_energy.Formula

public section

namespace Phybook.fission_energy

/-- Both sides use the same separate protons and neutrons, so that mass cancels. -/
theorem proof : statement := by
  rintro Q B_f B_i m_i m_f c_0 M ⟨_, h1, h2, h3⟩
  simp only [Phybook.nuclear_reaction_energy.formula] at *
  unfold formula
  rw [h1, h2, h3]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (Q B_f B_i m_i m_f c_0 M : ℝ), assumptions Q B_f B_i m_i m_f c_0 M := by
  exact ⟨1, 1, 0, 1, 0, 1, 1, by norm_num [assumptions,
    Phybook.nuclear_reaction_energy.formula]⟩

end Phybook.fission_energy
