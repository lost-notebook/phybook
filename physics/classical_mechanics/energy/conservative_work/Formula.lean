module

public import Mathlib

@[expose] public section

namespace Phybook.conservative_work

/-- Work and potential energy: `W_c = -(U_f - U_i)`. `W_c`: work done by the conservative force (J);
`U_f`: final potential energy (J); `U_i`: starting potential energy (J). -/
def formula (W_c U_f U_i : ℝ) : Prop :=
  W_c = -(U_f - U_i)

end Phybook.conservative_work
