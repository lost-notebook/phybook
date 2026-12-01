module

public import Mathlib

@[expose] public section

namespace Phybook.normal_strain

/-- Normal strain: `eps = dL / L_0`. `eps`: average engineering strain along the
original length, positive when stretched; `dL`: change in length (m); `L_0`: original length (m). -/
def formula (ε ΔL L_0 : ℝ) : Prop :=
  ε = ΔL / L_0

end Phybook.normal_strain
