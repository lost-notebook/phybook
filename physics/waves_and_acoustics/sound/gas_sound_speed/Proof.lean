module

public import physics.waves_and_acoustics.sound.gas_sound_speed.Formula

public section

namespace Phybook.gas_sound_speed

/-- The amount and volume of gas cancel out. -/
theorem proof : statement := by
  rintro c γ R T M p V n ρ m ⟨hn, hV, hM, hc, h1, h2, h3, h4⟩
  simp only [Phybook.ideal_gas_law.formula, Phybook.mass_density.formula] at *
  have hp : p = n * R * T / V := by rw [eq_div_iff hV.ne', h3]
  have h : γ * R * T / M = c ^ 2 := by
    rw [h2, h4, h1, hp]
    field_simp
  unfold formula
  rw [h, Real.sqrt_sq hc]

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (c γ R T M p V n ρ m : ℝ), assumptions c γ R T M p V n ρ m := by
  exact ⟨1, 1, 1, 1, 1, 1, 1, 1, 1, 1, by norm_num [assumptions,
    Phybook.ideal_gas_law.formula,
    Phybook.mass_density.formula]⟩

end Phybook.gas_sound_speed
