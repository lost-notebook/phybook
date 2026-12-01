---
tags: [rule, law]
---

# Pascal's principle

<!-- BEGIN GENERATED: facts -->
**Law**

```text
dp_1 = dp_2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `dp_1` | change in pressure at one point | `Pa` |
| `dp_2` | change in pressure at another point | `Pa` |

- **Assumes:** still, enclosed fluid that can't be compressed; the fluid has settled after the change
- **Doesn't apply to:** moving fluids
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

If you raise the pressure at one point in a still, enclosed fluid, it rises by the same amount **everywhere** in the fluid.

## Worked example

A pump raises the pressure at one end of a closed, still hydraulic line by 50 000 Pa (made-up value). The pressure at the other end also rises by 50 000 Pa.

## When it works

Use it for enclosed liquids once they've settled. The **changes** in pressure are the same, but the pressures themselves may differ because of depth. Moving fluids can lose pressure.

## Common mistakes

- Saying the pressure is the same everywhere, regardless of depth.
- Using it while fluid is flowing quickly.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Pressure](../pressure.md)
- **Fields:** [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md)
- **Used to derive:** [Hydraulic press](../hydraulic_press/hydraulic_press.md)
- **Related:** [Pressure with depth](../hydrostatic_pressure/hydrostatic_pressure.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/14-3-pascals-principle-and-hydraulics>: Pascal's principle for an enclosed fluid
<!-- END GENERATED: links -->
