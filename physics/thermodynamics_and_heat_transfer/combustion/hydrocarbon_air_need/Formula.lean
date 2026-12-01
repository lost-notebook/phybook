module

public import Mathlib
public import physics.thermodynamics_and_heat_transfer.combustion.air_fuel_ratio.Formula

@[expose] public section

namespace Phybook.hydrocarbon_air_need

/-- Air needed to burn a hydrocarbon: `AF_st = (1 + r) * (x + y / 4) * M_a / M_f`. `AF_st`: air–fuel
ratio by mass for exactly enough air; `r`: moles of other gases in air for each mole of oxygen,
about 3.76; `x`: carbon atoms in each fuel molecule; `y`: hydrogen atoms in each fuel molecule;
`M_a`: average mass of one mole of air (kg/mol); `M_f`: mass of one mole of fuel (kg/mol). -/
def formula (AF_st r x y M_a M_f : ℝ) : Prop :=
  AF_st = (1 + r) * (x + y / 4) * M_a / M_f

/-- Everything the result needs. -/
def assumptions (AF_st r x y M_a M_f n_f n_o m_a m_f : ℝ) : Prop :=
  0 < n_f ∧ 0 < M_f ∧ 2 * n_o = n_f * (2 * x + y / 2) ∧ m_a = (1 + r) * n_o * M_a ∧
    m_f = n_f * M_f ∧ Phybook.air_fuel_ratio.formula AF_st m_a m_f

/-- The assumptions lead to the formula. -/
abbrev statement : Prop :=
  ∀ (AF_st r x y M_a M_f n_f n_o m_a m_f : ℝ),
    assumptions AF_st r x y M_a M_f n_f n_o m_a m_f → formula AF_st r x y M_a M_f

end Phybook.hydrocarbon_air_need
