module

public import Mathlib

@[expose] public section

namespace Phybook.poisson_ratio

/-- Poisson's ratio: `nu = -eps_t / eps_l`. `nu`: Poisson's ratio; `eps_t`: sideways strain;
`eps_l`: strain along the force. -/
def formula (ν ε_t ε_l : ℝ) : Prop :=
  ν = -ε_t / ε_l

end Phybook.poisson_ratio
