module

public import physics.electromagnetism.magnetism.magnetic_force_on_wire.Formula

public section

namespace Phybook.magnetic_force_on_wire

/-- In time `Δt`, all `N` charges in the wire move its full length and pass through its end. -/
theorem proof : statement := by
  rintro F i L B θ N q v f Δt ⟨ht, _, _, hv, h1, h2, h3⟩
  unfold Phybook.electric_current.formula at h1
  unfold Phybook.magnetic_force_on_charge.formula at h2
  unfold formula
  rw [h3, h2, h1, hv]
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (F i L B θ N q v f Δt : ℝ), assumptions F i L B θ N q v f Δt := by
  exact ⟨0, 1, 1, 1, 0, 1, 1, 1, 0, 1, by norm_num [assumptions,
    Phybook.electric_current.formula, Phybook.magnetic_force_on_charge.formula]⟩

end Phybook.magnetic_force_on_wire
