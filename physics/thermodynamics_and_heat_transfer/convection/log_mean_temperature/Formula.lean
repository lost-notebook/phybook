module

public import Mathlib

@[expose] public section

namespace Phybook.log_mean_temperature

/-- Log-mean temperature difference: `dT_lm = (dT_1 - dT_2) / log(dT_1 / dT_2)`. `dT_lm`: log-mean
temperature difference (K); `dT_1`: temperature difference between the fluids at one end (K);
`dT_2`: temperature difference between the fluids at the other end (K). -/
def formula (ΔT_lm ΔT_1 ΔT_2 : ℝ) : Prop :=
  ΔT_lm = (ΔT_1 - ΔT_2) / Real.log (ΔT_1 / ΔT_2)

end Phybook.log_mean_temperature
