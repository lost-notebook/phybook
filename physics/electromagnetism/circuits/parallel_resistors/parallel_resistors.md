---
tags: [rule, derived]
---

# Resistors in parallel

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
1 / R_eq = 1 / R_1 + 1 / R_2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `R_eq` | total resistance | `ohm` |
| `R_1` | resistance of resistor 1 | `ohm` |
| `R_2` | resistance of resistor 2 | `ohm` |

- **Conditions:** `R_1 > 0`; `R_2 > 0`
- **Assumes:** the same voltage is across both resistors; both resistors follow Ohm's law
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Side-by-side resistors have the same voltage and share the current. The total resistance is **less than the smaller resistor's**, because there are more paths for the current.

## Worked example

Two 100 Ω resistors in parallel have a total resistance of 50 Ω (made-up values).

## When it works

Use it only when both ends of the resistors are connected together.

## Common mistakes

- Forgetting to take the reciprocal at the end.
- Assuming the current always splits equally.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Circuits](../circuits.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Electronics](../../../../fields/field_electronics.md)
- **Builds on:** [Kirchhoff's current law](../kirchhoff_current_law/kirchhoff_current_law.md), [Ohm's law](../ohms_law/ohms_law.md)
- **Related:** [Resistors in series](../series_resistors/series_resistors.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/10-2-resistors-in-series-and-parallel>: Resistors in parallel
<!-- END GENERATED: links -->
