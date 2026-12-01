module

public import Mathlib

@[expose] public section

namespace Phybook.blast_impulse

/-- The positive impulse `i_s` (Pa·s) on each square metre is the integral of excess pressure `p_ex`
(Pa) over the positive phase, which lasts `t_p` (s). -/
def formula (i_s : ℝ) (p_ex : ℝ → ℝ) (t_p : ℝ) : Prop :=
  i_s = ∫ t in (0 : ℝ)..t_p, p_ex t

end Phybook.blast_impulse
