module

public import physics.thermodynamics_and_heat_transfer.thermal_radiation.net_radiation.Formula

public section

namespace Phybook.net_radiation

/-- Subtract the radiation absorbed from the radiation given off. With equal emissivity and
absorptivity, the absorbed part has the same form. -/
theorem proof : statement := by
  rintro P_net e σ A T T_s P_out P_in ⟨_, _, _, _, _, _, h1, h2, h3⟩
  unfold Phybook.stefan_boltzmann_law.formula at h1 h2
  unfold formula
  rw [h3, h1, h2]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (P_net e σ A T T_s P_out P_in : ℝ), assumptions P_net e σ A T T_s P_out P_in := by
  exact ⟨0, 1, 1, 1, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.stefan_boltzmann_law.formula]⟩

end Phybook.net_radiation
