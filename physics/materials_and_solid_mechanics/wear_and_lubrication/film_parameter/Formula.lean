module

public import Mathlib

@[expose] public section

namespace Phybook.film_parameter

/-- Lubrication film parameter: `Lambda = h_min / sqrt(s_a**2 + s_b**2)`. `Lambda`: film parameter;
`h_min`: smallest oil film thickness (m); `s_a`: RMS roughness of surface a (m); `s_b`: RMS
roughness of surface b (m). -/
def formula (Λ h_min s_a s_b : ℝ) : Prop :=
  Λ = h_min / Real.sqrt (s_a ^ 2 + s_b ^ 2)

end Phybook.film_parameter
