module

public import Mathlib
public import physics.electromagnetism.magnetism.magnetic_dipole_moment.Formula
public import physics.electromagnetism.magnetism.magnetic_force_on_wire.Formula

@[expose] public section

namespace Phybook.dipole_torque

/-- Torque on a current loop: `tau = m_d * B * sin(theta)`. `tau`: size of the torque (N*m); `m_d`:
magnetic dipole moment (A*m^2); `B`: size of the magnetic field (T); `theta`: angle between the
dipole moment and the field (rad). In the assumptions, `N` turns of current `I` form a rectangle
with sides `a` (at right angles to the field) and `b`; each side `a` feels force `F`, and its
lever arm is `b / 2 * sin(theta)`. -/
def formula (τ m_d B θ : ℝ) : Prop :=
  τ = m_d * B * Real.sin θ

/-- Everything the result needs. -/
def assumptions (τ m_d B θ N I a b F : ℝ) : Prop :=
  0 < a ∧ 0 < b ∧ Phybook.magnetic_dipole_moment.formula m_d N I (a * b) ∧
    Phybook.magnetic_force_on_wire.formula F (N * I) a B (Real.pi / 2) ∧
    τ = 2 * F * (b / 2 * Real.sin θ)

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (τ m_d B θ N I a b F : ℝ),
    assumptions τ m_d B θ N I a b F → formula τ m_d B θ

end Phybook.dipole_torque
