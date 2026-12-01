module

public import Mathlib

@[expose] public section

namespace Phybook.first_order_energy_shift

/-- The first-order energy change `E_1` (J) is the average of the Hermitian matrix `V` (J) in the
normalised unchanged state `ψ`. -/
def formula {n : ℕ} (E_1 : ℝ) (ψ : Fin n → ℂ) (V : Fin n → Fin n → ℂ) : Prop :=
  (E_1 : ℂ) = ∑ i, ∑ j, starRingEnd ℂ (ψ i) * V i j * ψ j

end Phybook.first_order_energy_shift
