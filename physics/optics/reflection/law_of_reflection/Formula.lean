module

public import Mathlib

@[expose] public section

namespace Phybook.law_of_reflection

/-- Law of reflection: `theta_r = theta_i`. `theta_r`: angle of reflection (rad); `theta_i`: angle
of incidence (rad). -/
def formula (θ_r θ_i : ℝ) : Prop :=
  θ_r = θ_i

end Phybook.law_of_reflection
