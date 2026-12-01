module

public import Mathlib

@[expose] public section

namespace Phybook.normal_stress

/-- Normal stress: `sigma = F / A`. `sigma`: normal stress, positive when pulled (Pa); `F`: force at
right angles to the area (N); `A`: cross-sectional area (m^2). -/
def formula (σ F A : ℝ) : Prop :=
  σ = F / A

end Phybook.normal_stress
