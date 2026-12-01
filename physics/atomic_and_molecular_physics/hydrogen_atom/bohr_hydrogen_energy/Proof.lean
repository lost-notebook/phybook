module

public import physics.atomic_and_molecular_physics.hydrogen_atom.bohr_hydrogen_energy.Formula

public section

namespace Phybook.bohr_hydrogen_energy

/-- Find speed from the force and angular momentum, then use it in the total energy. -/
theorem proof : statement := by
  rintro E_n m_e k e n ħ v r F K ⟨hm, hk, he, hn, hh, hv, hr, h1, h2, h3, h4, h5⟩
  simp only [Phybook.coulombs_law.formula, Phybook.centripetal_force.formula, Phybook.kinetic_energy.formula] at *
  have hb : m_e * v ^ 2 * r = k * e ^ 2 := by
    have e1 : F = k * e ^ 2 / r ^ 2 := by
      have e2 : k * e * -e / r ^ 2 = -(k * e ^ 2 / r ^ 2) := by ring
      rw [e2] at h1
      linarith
    rw [e1] at h2
    field_simp at h2
    linarith
  have hv2 : v * (n * ħ) = k * e ^ 2 := by
    rw [← h3, ← hb]
    ring
  have hv3 : v = k * e ^ 2 / (n * ħ) := by
    rw [eq_div_iff (by positivity), hv2]
  have hp : k * e ^ 2 / r = m_e * v ^ 2 := by
    rw [← hb]
    field_simp
  unfold formula
  rw [h5, hp, h4, hv3]
  field_simp
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (E_n m_e k e n ħ v r F K : ℝ), assumptions E_n m_e k e n ħ v r F K := by
  exact ⟨-1 / 2, 1, 1, 1, 1, 1, 1, 1, 1, 1 / 2, by norm_num [assumptions,
    Phybook.coulombs_law.formula,
    Phybook.centripetal_force.formula,
    Phybook.kinetic_energy.formula]⟩

end Phybook.bohr_hydrogen_energy
