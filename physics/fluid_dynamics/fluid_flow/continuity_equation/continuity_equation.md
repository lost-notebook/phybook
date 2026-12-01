---
tags: [rule, derived]
---

# Continuity equation

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
A_1 * v_1 = A_2 * v_2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `A_1` | area at point 1 | `m^2` |
| `v_1` | average speed at point 1 | `m/s` |
| `A_2` | area at point 2 | `m^2` |
| `v_2` | average speed at point 2 | `m/s` |

- **Conditions:** `A_1 > 0`; `A_2 > 0`
- **Assumes:** steady flow; same density at both points; nothing enters or leaves between them
- **Doesn't apply to:** changing density; pipes that split, unless every branch is included
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The same mass must pass through every part of a pipe each second. If the density stays the same, fluid **speeds up** where the pipe is narrower.

## Worked example

Water moves at 1.0 m/s through a 0.0020 m² pipe, which narrows to 0.0010 m² (made-up values). Its speed there is `0.0020 × 1.0 / 0.0010 = 2.0 m/s`.

## When it works

Use it for steady flow of liquids, or of gases whose density hardly changes. If density changes, compare mass flow rates instead.

## Common mistakes

- Using it when a pipe splits, without adding up all the branches.
- Using it for fast-moving gas without allowing for changes in density.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Fluid flow](../fluid_flow.md)
- **Fields:** [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md)
- **Builds on:** [Mass flow rate](../mass_flow_rate/mass_flow_rate.md)
- **Situations:** [Water tank and tap: Open, with friction ignored](../../../../objects/water_tank_and_tap/situations/water_tank_and_tap_flowing.md)
- **Objects:** [Water tank and tap](../../../../objects/water_tank_and_tap/water_tank_and_tap.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/14-5-fluid-dynamics>: Equal mass flow at two points, and the version for constant density
<!-- END GENERATED: links -->
