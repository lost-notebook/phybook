module

public import physics.nuclear_physics.nuclear_reactions.nuclear_reaction_energy.Formula

public section

namespace Phybook.nuclear_reaction_energy

/-- A change in total rest energy becomes a change in kinetic energy. -/
theorem proof : statement := by
  rintro Q m_i m_f c_0 K_i K_f E_i E_f ⟨h1, h2, h3, h4⟩
  simp only [Phybook.relativistic_energy.formula] at *
  unfold formula
  rw [h4]
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (Q m_i m_f c_0 K_i K_f E_i E_f : ℝ), assumptions Q m_i m_f c_0 K_i K_f E_i E_f := by
  exact ⟨0, 1, 1, 1, 0, 0, 1, 1, by norm_num [assumptions,
    Phybook.relativistic_energy.formula]⟩

end Phybook.nuclear_reaction_energy
