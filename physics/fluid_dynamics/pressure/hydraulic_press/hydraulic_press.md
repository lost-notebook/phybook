---
tags: [rule, derived]
---

# Hydraulic press

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
F_2 = F_1 * A_2 / A_1
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F_2` | extra force on piston 2 | `N` |
| `F_1` | extra force on piston 1 | `N` |
| `A_2` | area of piston 2 | `m^2` |
| `A_1` | area of piston 1 | `m^2` |

- **Conditions:** `A_1 > 0`; `A_2 > 0`
- **Assumes:** still, enclosed liquid that can't be compressed; no friction or leaks
- **Doesn't apply to:** systems with significant friction or leaks
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A small force on a small piston can create a large force on a large piston, because both pistons feel the same **increase in pressure**. You don't gain energy. The small piston has to move farther.

## Worked example

You push with an extra 100 N on a 0.0010 m² piston, and the other piston's area is 0.020 m² (made-up values). It gains `100 × 0.020 / 0.0010 = 2000 N`.

## When it works

Use it for **extra** forces in a settled system. If the pistons are at different heights, their total pressures differ. Friction and leaks reduce the force.

## Common mistakes

- Swapping the two areas.
- Thinking the press creates extra energy.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Pressure](../pressure.md)
- **Fields:** [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md)
- **Builds on:** [Pressure](../fluid_pressure/fluid_pressure.md), [Pascal's principle](../pascals_principle/pascals_principle.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/14-3-pascals-principle-and-hydraulics>: Force and area in a hydraulic system
<!-- END GENERATED: links -->
