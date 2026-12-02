module

public import Mathlib
public import physics.earth_and_environmental_physics.geomagnetism.geomagnetic_dipole_field.Formula

@[expose] public section

namespace Phybook.geomagnetic_inclination

/-- Dip angle of a dipole field: `tan(I) = 2 * tan(lam_m)`. `I`: dip angle below the horizontal
(rad); `lam`: magnetic latitude (rad). In the assumptions, the dipole field has parts `B_r` and
`B_θ` at colatitude `θ`; the dip angle's tangent is the vertical part over the horizontal part,
and the latitude is `π / 2 - θ`. -/
def formula (I lam : ℝ) : Prop :=
  Real.tan I = 2 * Real.tan lam

/-- Everything the result needs. -/
def assumptions (I lam B_r B_θ μ_0 m θ r : ℝ) : Prop :=
  0 < μ_0 ∧ 0 < m ∧ 0 < r ∧ 0 < θ ∧ θ < Real.pi ∧
    Phybook.geomagnetic_dipole_field.formula B_r B_θ μ_0 m θ r ∧
    Real.tan I = B_r / B_θ ∧ lam = Real.pi / 2 - θ

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (I lam B_r B_θ μ_0 m θ r : ℝ),
    assumptions I lam B_r B_θ μ_0 m θ r → formula I lam

end Phybook.geomagnetic_inclination
