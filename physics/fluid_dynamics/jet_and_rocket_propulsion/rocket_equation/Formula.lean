module

public import Mathlib

@[expose] public section

namespace Phybook.rocket_equation

/-- Ideal rocket equation: `dv = v_eq * log(m_0 / m_1)`. `dv`: ideal increase in speed (m/s);
`v_eq`: thrust divided by propellant flow rate (effective exhaust speed) (m/s); `m_0`: starting
mass (kg); `m_1`: final mass, with the rocket and remaining propellant (kg). -/
def formula (Δv v_eq m_0 m_1 : ℝ) : Prop :=
  Δv = v_eq * Real.log (m_0 / m_1)

/-- Everything the result needs. -/
def assumptions (Δv v_eq m_0 m_1 t : ℝ) (v m dv dm : ℝ → ℝ) : Prop :=
  0 < v_eq ∧ (∀ s, 0 < m s) ∧ (∀ s, HasDerivAt v (dv s) s) ∧
    (∀ s, HasDerivAt m (dm s) s) ∧ (∀ s, m s * dv s = -(v_eq * dm s)) ∧
    m_0 = m 0 ∧ m_1 = m t ∧ Δv = v t - v 0

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (Δv v_eq m_0 m_1 t : ℝ) (v m dv dm : ℝ → ℝ),
    assumptions Δv v_eq m_0 m_1 t v m dv dm → formula Δv v_eq m_0 m_1

end Phybook.rocket_equation
