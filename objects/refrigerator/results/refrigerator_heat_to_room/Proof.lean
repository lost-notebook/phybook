module

public import objects.refrigerator.results.refrigerator_heat_to_room.Formula

public section

namespace Phybook.refrigerator_heat_to_room

/-- Use the COP to replace the work in the energy balance. -/
theorem proof : statement := by
  rintro Q_h Q_c COP W ⟨hQ, hW, h1, h2⟩
  unfold Phybook.refrigerator_balance.formula at h1
  unfold Phybook.refrigerator_performance.formula at h2
  unfold formula
  rw [h1, h2]
  field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (Q_h Q_c COP W : ℝ), assumptions Q_h Q_c COP W := by
  exact ⟨2, 1, 1, 1, by norm_num [assumptions, Phybook.refrigerator_balance.formula,
    Phybook.refrigerator_performance.formula]⟩

end Phybook.refrigerator_heat_to_room
