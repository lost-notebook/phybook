module

public import physics.<sector>.<topic>.<rule_id>.Formula

public section

namespace Phybook.<rule_id>

/-- <How the proof works.> -/
theorem proof : statement := by
  rintro x y ⟨_, h⟩
  unfold formula
  linarith

/-- An example that meets every assumption, so they don't contradict each other. -/
theorem assumptions_possible : ∃ x y : ℝ, assumptions x y :=
  ⟨1, 2, by norm_num [assumptions]⟩

end Phybook.<rule_id>
