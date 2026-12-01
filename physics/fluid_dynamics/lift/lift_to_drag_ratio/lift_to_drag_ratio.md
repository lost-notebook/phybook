---
tags: [rule, definition]
---

# Lift-to-drag ratio

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
r_LD = L / F_d
```

| Symbol | Meaning | Unit |
|---|---|---|
| `r_LD` | lift-to-drag ratio | none |
| `L` | size of the lift | `N` |
| `F_d` | size of the total drag | `N` |

- **Conditions:** `F_d > 0`
- **Assumes:** lift and drag are measured in the same flight conditions
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This shows how much lift an aircraft gets for its drag. A higher ratio means it can glide farther.

## Worked example

A paper plane has 0.050 N of lift and 0.010 N of drag (made-up values). Its ratio is `0.050 / 0.010 = 5.0`.

## When it works

The ratio changes with speed and the wing's angle. Use the drag of the **whole aircraft**, not just its wings.

## Common mistakes

- Using wing drag instead of total drag.
- Assuming the ratio is the same at every speed.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Lift](../lift.md)
- **Fields:** [Aerodynamics](../../../../fields/field_aerodynamics.md)
- **Used in results:** [Paper plane: steady glide distance](../../../../objects/paper_plane/results/paper_plane_glide_distance/paper_plane_glide_distance.md)
- **Related:** [Lift](../lift_force/lift_force.md), [Air drag](../../drag/air_drag/air_drag.md), [Steady glide](../glide_ratio/glide_ratio.md)
- **Situations:** [Paper plane: Steady glide](../../../../objects/paper_plane/situations/paper_plane_gliding.md)
- **Objects:** [Paper plane](../../../../objects/paper_plane/paper_plane.md)

## Sources

- <https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/lift-to-drag-ratio/>: Lift-to-drag ratio as a measure of efficiency
<!-- END GENERATED: links -->
