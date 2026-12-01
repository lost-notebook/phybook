module

public import physics.electromagnetism.circuits.resistive_heating.Formula

public section

namespace Phybook.resistive_heating

/-- Put Ohm's law into the electrical power formula. -/
theorem proof : statement := by
  rintro P i R V ⟨_, h1, h2⟩
  unfold Phybook.ohms_law.formula at h1
  unfold Phybook.electrical_power.formula at h2
  unfold formula
  rw [h2, h1]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (P i R V : ℝ), assumptions P i R V := by
  exact ⟨4, 2, 1, 2, by norm_num [assumptions, Phybook.ohms_law.formula,
    Phybook.electrical_power.formula]⟩

end Phybook.resistive_heating
