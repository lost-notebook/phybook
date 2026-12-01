module

public import Mathlib
public import physics.quantum_mechanics.schrodinger_equation.schrodinger_time_independent.Formula

@[expose] public section

namespace Phybook.particle_in_box

/-- Particle in an infinite box: `E_n = n**2 * pi**2 * hbar**2 / (2 * m * L**2)`. `E_n`: energy of
level n (J); `n`: level number: 1, 2, 3, ...; `hbar`: reduced Planck constant (J*s); `m`:
particle mass (kg); `L`: box length (m). -/
def formula (E_n n ħ m L : ℝ) : Prop :=
  E_n = n ^ 2 * Real.pi ^ 2 * ħ ^ 2 / (2 * m * L ^ 2)

/-- Everything the result needs. -/
def assumptions (E_n n ħ m L A k : ℝ) (ψ ψ_xx : ℝ → ℝ) : Prop :=
  0 < m ∧ 0 < L ∧ 0 < n ∧ A ≠ 0 ∧ k = n * Real.pi / L ∧ ψ = (fun x => A * Real.sin (k * x)) ∧
    Phybook.schrodinger_time_independent.formula ħ m E_n (fun _ => 0) ψ ψ_xx

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (E_n n ħ m L A k : ℝ) (ψ ψ_xx : ℝ → ℝ),
    assumptions E_n n ħ m L A k ψ ψ_xx → formula E_n n ħ m L

end Phybook.particle_in_box
