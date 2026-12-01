module

public import Mathlib

@[expose] public section

namespace Phybook.first_law_thermodynamics

/-- First law of thermodynamics: `dU = Q - W`. `dU`: change in internal energy (J); `Q`: heat added
to the system (J); `W`: work done by the system (J). -/
def formula (ΔU Q W : ℝ) : Prop :=
  ΔU = Q - W

end Phybook.first_law_thermodynamics
