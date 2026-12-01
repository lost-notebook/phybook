module

public import objects.loaded_shelf.results.loaded_shelf_sag.Formula

public section

namespace Phybook.loaded_shelf_sag

/-- Use the load on each metre and the rectangle's second moment of area. -/
theorem proof : statement := by
  rintro d W L E b h w I x_F ⟨hL, hE, hb, hh, _, ⟨h1, _⟩, h2, h3⟩
  simp only [Phybook.rectangle_second_moment.formula, Phybook.beam_sag_uniform_load.formula] at *
  unfold formula
  rw [h3, h2, h1]
  field_simp
  ring

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (d W L E b h w I x_F : ℝ), assumptions d W L E b h w I x_F := by
  exact ⟨5 / 32, 1, 1, 1, 1, 1, 1, 1 / 12, 1 / 2, by norm_num [assumptions,
    Phybook.uniform_load.formula,
    Phybook.rectangle_second_moment.formula,
    Phybook.beam_sag_uniform_load.formula]⟩

end Phybook.loaded_shelf_sag
