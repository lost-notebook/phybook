module

public import Mathlib

@[expose] public section

namespace Phybook.electron_spin

/-- Electron spin component: `S_z = m_s * hbar`. `S_z`: spin angular momentum along the chosen
direction (J*s); `m_s`: spin number, either 1/2 or −1/2; `hbar`: reduced Planck constant (J*s). -/
def formula (S_z m_s ħ : ℝ) : Prop :=
  S_z = m_s * ħ

end Phybook.electron_spin
