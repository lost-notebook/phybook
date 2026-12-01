module

public import Mathlib

@[expose] public section

namespace Phybook.body_efficiency

/-- Body's mechanical efficiency: `eta_b = W_m / E_m`. `eta_b`: mechanical efficiency, where 1 is
100%; `W_m`: useful mechanical work (J); `E_m`: chemical energy used by the body during the
activity (J). -/
def formula (η_b W_m E_m : ℝ) : Prop :=
  η_b = W_m / E_m

end Phybook.body_efficiency
