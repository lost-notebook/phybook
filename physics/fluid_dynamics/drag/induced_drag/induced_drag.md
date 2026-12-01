---
tags: [rule, experimental]
---

# Induced drag coefficient

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
C_Di = C_L**2 / (pi * AR * e)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `C_Di` | induced drag coefficient | none |
| `C_L` | lift coefficient | none |
| `AR` | aspect ratio, which is wingspan squared divided by wing area | none |
| `e` | wing efficiency factor | none |

- **Conditions:** `AR > 0`; `e > 0`
- **Assumes:** wing with a tip at each end; e is known for this wing in matching conditions
- **Doesn't apply to:** stalled wings; flight near the ground; speeds near or above the speed of sound
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Making lift with a wing also creates **induced drag**. Long, narrow wings have less of it for the same lift coefficient. An ideal elliptical spread of lift has `e = 1`.

With `e = 1`, this comes from theory. Here, it's marked experimental because `e` is usually measured or estimated for real wings.

## Worked example

A wing has `C_L = 0.50`, `AR = 6.0` and `e = 0.80` (made-up values). Its induced drag coefficient is `0.50² / (π × 6.0 × 0.80) ≈ 0.017`.

## When it works

Use it for ordinary wings below stall, well below the speed of sound. Use the same reference area for the lift and drag coefficients. Short wings, flight near the ground and high speeds need other data.

## Common mistakes

- Treating it as the total drag coefficient. Other kinds of drag must be added.
- Adding it when your measured `C_d` already includes it.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Drag](../drag.md)
- **Fields:** [Aerodynamics](../../../../fields/field_aerodynamics.md)
- **Related:** [Air drag](../air_drag/air_drag.md), [Lift](../../lift/lift_force/lift_force.md)
- **Situations:** [Paper plane: Steady glide](../../../../objects/paper_plane/situations/paper_plane_gliding.md)
- **Objects:** [Paper plane](../../../../objects/paper_plane/paper_plane.md)

## Sources

- <https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/induced-drag-coefficient/>: Induced drag coefficient, aspect ratio and wing efficiency
<!-- END GENERATED: links -->
