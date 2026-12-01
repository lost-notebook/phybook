module

public import objects.bicycle_wheel.results.bicycle_wheel_rolling_energy.Formula

public section

namespace Phybook.bicycle_wheel_rolling_energy

/-- Add the two kinetic energies. Rolling links the spin to the forward speed. -/
theorem proof : statement := by
  rintro K_total m I R v ω K_t K_r ⟨_, _, hR, h1, h2, h3, h4⟩
  unfold Phybook.kinetic_energy.formula at h1
  unfold Phybook.rotational_kinetic_energy.formula at h2
  unfold Phybook.rolling_without_slipping.formula at h3
  unfold formula
  rw [h4, h1, h2, h3]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (K_total m I R v ω K_t K_r : ℝ), assumptions K_total m I R v ω K_t K_r := by
  exact ⟨1, 1, 1, 1, 1, 1, 1 / 2, 1 / 2, by norm_num [assumptions,
    Phybook.kinetic_energy.formula, Phybook.rotational_kinetic_energy.formula,
    Phybook.rolling_without_slipping.formula]⟩

end Phybook.bicycle_wheel_rolling_energy
