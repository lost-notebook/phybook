module

public import Mathlib

@[expose] public section

namespace Phybook.heat_exchanger_rate

/-- Heat exchanger: `q = U * A * dT_lm`. `q`: heat flow between the fluids (W); `U`: measured
overall heat transfer coefficient (W/(m^2*K)); `A`: area used to find U (m^2); `dT_lm`: log-mean
temperature difference (K). -/
def formula (q U A ΔT_lm : ℝ) : Prop :=
  q = U * A * ΔT_lm

end Phybook.heat_exchanger_rate
