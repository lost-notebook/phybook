module

public import physics.condensed_matter.crystals.cubic_crystal_density.Formula

public section

namespace Phybook.cubic_crystal_density

/-- Divide the mass of the atoms in one cube by its volume. -/
theorem proof : statement := by
  rintro ρ n M N_A a m ⟨hN, ha, h1, h2⟩
  simp only [Phybook.mass_density.formula] at *
  unfold formula
  rw [h2, h1]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (ρ n M N_A a m : ℝ), assumptions ρ n M N_A a m := by
  exact ⟨1, 1, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.mass_density.formula]⟩

end Phybook.cubic_crystal_density
