module

public import Mathlib

@[expose] public section

namespace Phybook.equivalence_ratio

/-- Equivalence ratio: `phi = AF_st / AF`. `phi`: equivalence ratio; `AF_st`: air–fuel ratio for
exactly enough air; `AF`: actual air–fuel ratio. -/
def formula (φ AF_st AF : ℝ) : Prop :=
  φ = AF_st / AF

end Phybook.equivalence_ratio
