module

public import Mathlib

@[expose] public section

namespace Phybook.strong_coupling

/-- Strength of the strong force: `alpha_s = 12 * pi / ((33 - 2 * n_f) * log(Q_e**2 / Lam**2))`.
`alpha_s`: strength of the strong interaction; `n_f`: number of quark types included at this
energy; `Q_e`: energy scale of the interaction (J); `Lam`: measured QCD scale, as an energy (J). -/
def formula (α_s n_f Q_e Λ : ℝ) : Prop :=
  α_s = 12 * Real.pi / ((33 - 2 * n_f) * Real.log (Q_e ^ 2 / Λ ^ 2))

end Phybook.strong_coupling
