module

public import Mathlib

@[expose] public section

namespace Phybook.hubble_law

/-- Hubble–Lemaître law: `v_h = H_0 * d`. `v_h`: recession speed (m/s); `H_0`: present expansion
rate (1/s); `d`: present proper distance (m). -/
def formula (v_h H_0 d : ℝ) : Prop :=
  v_h = H_0 * d

end Phybook.hubble_law
