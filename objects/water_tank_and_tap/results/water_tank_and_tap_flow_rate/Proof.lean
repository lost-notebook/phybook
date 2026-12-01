module

public import objects.water_tank_and_tap.results.water_tank_and_tap_flow_rate.Formula

public section

namespace Phybook.water_tank_and_tap_flow_rate

/-- Put Torricelli's speed into the volume flow rate. -/
theorem proof : statement := by
  rintro Q A_j g h v ⟨_, _, _, h1, h2⟩
  unfold Phybook.volume_flow_rate.formula at h1
  unfold Phybook.torricelli_law.formula at h2
  unfold formula
  rw [h1, h2]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (Q A_j g h v : ℝ), assumptions Q A_j g h v := by
  exact ⟨2, 1, 2, 1, 2, by norm_num [assumptions, Phybook.volume_flow_rate.formula,
    Phybook.torricelli_law.formula, show (4 : ℝ) = 2 ^ 2 by norm_num]⟩

end Phybook.water_tank_and_tap_flow_rate
