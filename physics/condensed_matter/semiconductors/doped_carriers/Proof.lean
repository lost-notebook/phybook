module

public import physics.condensed_matter.semiconductors.doped_carriers.Formula

public section

namespace Phybook.doped_carriers

/-- The product of electrons and holes is the same with and without doping. -/
theorem proof : statement := by
  rintro n N_D p n_i N_c N_v E_g k_B T ⟨hD, h1, h2, h3⟩
  simp only [Phybook.mass_action.formula] at *
  refine ⟨h1, ?_⟩
  rw [eq_div_iff hD.ne', ← h1]
  nlinarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (n N_D p n_i N_c N_v E_g k_B T : ℝ), assumptions n N_D p n_i N_c N_v E_g k_B T := by
  exact ⟨1, 1, 1, 1, 1, 1, 0, 1, 1, by norm_num [assumptions,
    Phybook.mass_action.formula]⟩

end Phybook.doped_carriers
