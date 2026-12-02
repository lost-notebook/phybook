module

public import Mathlib

@[expose] public section

namespace Phybook.freely_jointed_chain_size

/-- Size of a flexible polymer chain: `R_rms = b * sqrt(N)`. `R_rms`: typical (root-mean-square)
distance between the chain's two ends (m); `b`: length of each straight segment (m); `N`: number
of segments. -/
def formula (R_rms b N : ℝ) : Prop :=
  R_rms = b * Real.sqrt N

end Phybook.freely_jointed_chain_size
