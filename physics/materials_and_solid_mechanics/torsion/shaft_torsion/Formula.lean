module

public import Mathlib
public import physics.materials_and_solid_mechanics.elasticity.shear_modulus.Formula

@[expose] public section

namespace Phybook.shaft_torsion

/-- Twisting a round shaft: `J = pi * R**4 / 2; phi = T * L / (G * J); tau_max = T * R / J`. `J`:
polar second moment of area (m^4); `R`: shaft radius (m); `phi`: angle of twist (rad); `T`:
torque (N*m); `L`: shaft length (m); `G`: shear modulus (Pa); `tau_max`: highest shear stress,
at the surface (Pa). -/
def formula (J R φ T L G τ_max : ℝ) : Prop :=
  J = Real.pi * R ^ 4 / 2 ∧ φ = T * L / (G * J) ∧ τ_max = T * R / J

/-- Everything the result needs. -/
def assumptions (J R φ T L G τ_max : ℝ) (τ : ℝ → ℝ) : Prop :=
  0 < R ∧ 0 < L ∧ 0 < G ∧ J = Real.pi * R ^ 4 / 2 ∧
    (∀ r, Phybook.shear_modulus.formula (τ r) G (r * φ / L)) ∧ τ_max = τ R ∧
    T = ∫ r in (0 : ℝ)..R, r * τ r * (2 * Real.pi * r)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (J R φ T L G τ_max : ℝ) (τ : ℝ → ℝ),
    assumptions J R φ T L G τ_max τ → formula J R φ T L G τ_max

end Phybook.shaft_torsion
