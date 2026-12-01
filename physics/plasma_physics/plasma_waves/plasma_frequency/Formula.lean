module

public import Mathlib
public import physics.classical_mechanics.dynamics.newton_second_law.Formula
public import physics.classical_mechanics.oscillations.simple_harmonic_motion.Formula

@[expose] public section

namespace Phybook.plasma_frequency

/-- Electron plasma frequency: `omega_p = sqrt(n_e * e**2 / (eps_0 * m_e))`. `omega_p`: electron
plasma angular frequency (rad/s); `n_e`: electrons in each cubic metre (1/m^3); `e`: size of an
electron's charge (C); `eps_0`: permittivity of empty space (F/m); `m_e`: electron mass (kg). -/
def formula (ω_p n_e e ε_0 m_e : ℝ) : Prop :=
  ω_p = Real.sqrt (n_e * e ^ 2 / (ε_0 * m_e))

/-- Everything the result needs. -/
def assumptions (ω_p n_e e ε_0 m_e : ℝ) (x a E : ℝ → ℝ) : Prop :=
  0 < ε_0 ∧ 0 < m_e ∧ 0 ≤ ω_p ∧ x 0 ≠ 0 ∧ (∀ t, E t = n_e * e * x t / ε_0) ∧
    (∀ t, Phybook.newton_second_law.formula (-(e * E t)) m_e (a t)) ∧
    Phybook.simple_harmonic_motion.formula a ω_p x

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (ω_p n_e e ε_0 m_e : ℝ) (x a E : ℝ → ℝ),
    assumptions ω_p n_e e ε_0 m_e x a E → formula ω_p n_e e ε_0 m_e

end Phybook.plasma_frequency
