module

public import physics.materials_and_solid_mechanics.torsion.shaft_torsion.Formula

public section

namespace Phybook.shaft_torsion

/-- Add up the torque from thin rings, with shear strain growing outward from the middle. -/
theorem proof : statement := by
  rintro J R φ T L G τ_max τ ⟨hR, hL, hG, hJ, h1, h2, hT⟩
  simp only [Phybook.shear_modulus.formula] at *
  have hπ := Real.pi_pos
  have hi : (fun r : ℝ => r * τ r * (2 * Real.pi * r)) =
      fun r : ℝ => (2 * Real.pi * G * φ / L) * r ^ 3 := by
    funext r
    rw [h1 r]
    ring
  rw [hi, intervalIntegral.integral_const_mul, integral_pow] at hT
  have hJ0 : 0 < J := by rw [hJ]; positivity
  have hTJ : T = G * φ / L * J := by
    rw [hT, hJ]
    norm_num
    ring
  refine ⟨hJ, ?_, ?_⟩
  · rw [hTJ]
    field_simp
  · rw [h2, h1 R, hTJ]
    field_simp

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ (J R φ T L G τ_max : ℝ) (τ : ℝ → ℝ), assumptions J R φ T L G τ_max τ := by
  refine ⟨_, 1, 0, _, 1, 1, _, fun r => 1 * (r * 0 / 1), one_pos, one_pos, one_pos, rfl,
    fun r => rfl, rfl, rfl⟩

end Phybook.shaft_torsion
