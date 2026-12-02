module

public import Mathlib
public import physics.earth_and_environmental_physics.geomagnetism.geomagnetic_dipole_field.Formula

@[expose] public section

namespace Phybook.geomagnetic_inclination

/-- Dip angle of a dipole field: `tan(I) = 2 * tan(lam_m)`. `I`: dip angle below the horizontal,
positive downward (rad); `lam_m`: magnetic latitude, positive towards the geomagnetic north pole
(rad). In the assumptions, the dipole field has parts `B_r` (outward) and `B_θ` at angle `θ` from
the end of the axis the moment points to. Downward is `-B_r` and northward is `-B_θ`, so the dip
angle's tangent is `-B_r / B_θ`, and the latitude is `θ - π / 2`. -/
def formula (I lam_m : ℝ) : Prop :=
  Real.tan I = 2 * Real.tan lam_m

/-- Everything the result needs. -/
def assumptions (I lam_m B_r B_θ μ_0 m θ r : ℝ) : Prop :=
  0 < μ_0 ∧ 0 < m ∧ 0 < r ∧ 0 < θ ∧ θ < Real.pi ∧ -(Real.pi / 2) < I ∧ I < Real.pi / 2 ∧
    Phybook.geomagnetic_dipole_field.formula B_r B_θ μ_0 m θ r ∧
    Real.tan I = -B_r / B_θ ∧ lam_m = θ - Real.pi / 2

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (I lam_m B_r B_θ μ_0 m θ r : ℝ),
    assumptions I lam_m B_r B_θ μ_0 m θ r → formula I lam_m

end Phybook.geomagnetic_inclination
