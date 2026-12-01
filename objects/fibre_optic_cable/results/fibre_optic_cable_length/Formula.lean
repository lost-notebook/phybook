module

public import Mathlib
public import physics.optics.optical_fibres.fibre_loss.Formula

@[expose] public section

namespace Phybook.fibre_optic_cable_length

/-- Fibre-optic cable: length set by power loss: `L = (10 / a_dB) * log10(P_0 / P_min)`. `L`: length
where power falls to P_min (m); `a_dB`: loss in decibels for each metre (dB/m); `P_0`: power
entering the fibre (W); `P_min`: chosen power at the far end (W). -/
def formula (L a_dB P_0 P_min : ℝ) : Prop :=
  L = 10 / a_dB * Real.logb 10 (P_0 / P_min)

/-- Everything the result needs. -/
def assumptions (L a_dB P_0 P_min : ℝ) : Prop :=
  0 < a_dB ∧ 0 < P_0 ∧ 0 < P_min ∧ Phybook.fibre_loss.formula P_min P_0 a_dB L

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (L a_dB P_0 P_min : ℝ),
    assumptions L a_dB P_0 P_min → formula L a_dB P_0 P_min

end Phybook.fibre_optic_cable_length
