module

public import Mathlib

@[expose] public section

namespace Phybook.branching_fraction

/-- Branching fraction of a particle decay: `B_i = Gamma_i / Gamma`. `B_i`: share of decays that go
one way; `Gamma_i`: partial width for that way (J); `Gamma`: total decay width (J). -/
def formula (B_i Γ_i Γ : ℝ) : Prop :=
  B_i = Γ_i / Γ

end Phybook.branching_fraction
